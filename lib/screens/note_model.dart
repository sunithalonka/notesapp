import 'package:sqfnotes/screens/db_helper.dart';

class NoteModel {
  int? id;
  String title;
  String desc;

  NoteModel({required this.title, this.id,required this.desc});

  factory NoteModel.fromMap(Map<String,dynamic>  map){
    return NoteModel(
      id: map[DbHelper.NOTE_TABLE_ID],
        title: map[DbHelper.NOTE_TABLE_TITLE],
        desc:map[DbHelper.NOTE_TABLE_DESC]
    );
  }


  Map<String,dynamic> toMap(){
    return {
      DbHelper.NOTE_TABLE_TITLE :title,
      DbHelper.NOTE_TABLE_DESC: desc
    };
  }


}