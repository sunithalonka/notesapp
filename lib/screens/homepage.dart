import 'package:flutter/material.dart';
import 'package:sqfnotes/screens/db_helper.dart';
import 'package:sqfnotes/screens/note_model.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
TextEditingController titleController = TextEditingController();
TextEditingController descController = TextEditingController();
  List<NoteModel> allNotes = [];
  DbHelper? dbRef;
  @override
  void initState() {
    super.initState();
    dbRef = DbHelper.getInstance;
      getNotes();

  }

  getNotes()async{
    allNotes = await dbRef!.fetchNote();
    setState(() {
      
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notes'),
        centerTitle: true,
      ),
      body: allNotes.isNotEmpty? ListView.builder(
        itemCount: allNotes.length,
          itemBuilder:(context,index){
            var note = allNotes[index];
            return ListTile(
            leading: Text('${index+1}'),
              title: Text(note.title),
              subtitle: Text(note.desc),
              trailing:SizedBox(width: 100,child: Row(
                children: [
                  IconButton(onPressed: (){
                    showModalBottomSheet(context: context, builder: (context){
                      titleController.text = allNotes[index].title;
                      descController.text = allNotes[index].desc;
                      return getBottomsheetWidget(isUpdate:  true, id: allNotes[index].id!);
                    });
                  }, icon: Icon(Icons.edit, color: Colors.blue,)),
                  IconButton(onPressed: ()async{
                   bool check =await dbRef!.deleteNote(note);
                   if(check){
                     getNotes();
                   }
                  }, icon: Icon(Icons.delete, color: Colors.red,))
                ],
              ),),
              );
            

          } ): Center(child: Text('Not notes yet'),),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
        showModalBottomSheet(context: context, builder: (contex){
          return getBottomsheetWidget();
        });
      },child: Icon(Icons.add),),
    );
  }
  Widget getBottomsheetWidget({isUpdate = false, int id = 0}){
    return Container(
      width: double.infinity,
         child: Padding(
           padding: const EdgeInsets.all(15),
           child: Column(
             children: [
               Text(isUpdate? "Update Note": "Add Note", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
               SizedBox(height: 30,),
               TextField(
                 controller:titleController ,
                 decoration: InputDecoration(
                   label: Text('Title'),
                   hintText: 'Enter your title',
                   focusedBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(10)
                   ),
                   enabledBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(10)
                   )
                 ),
               ),
               SizedBox(height: 20,),
               TextField(
                 controller:descController ,
                 decoration: InputDecoration(
                   label: Text('Desc'),
                   hintText: 'Enter your Desc',
                   focusedBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(10)
                   ),
                   enabledBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(10)
                   )
                 ),
               ),
               SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: ()async{
                    NoteModel note = NoteModel(id:id, title: titleController.text, desc: descController.text);
                   bool check = isUpdate? await dbRef!.updateNote(note):await dbRef!.addNote(note);
                   if(check){
                     getNotes();
                     titleController.clear();
                     descController.clear();
                     Navigator.pop(context);
                   }
                  },
                      child: Text(isUpdate? 'Upate Note':'Add Note')),
                  ElevatedButton(onPressed: (){
                    Navigator.pop(context);
                  },
                      child: Text('Cancel'))
                ],
              )

             ],
           ),
         ),
    );
  }


}
