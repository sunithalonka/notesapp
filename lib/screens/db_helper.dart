import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqfnotes/screens/note_model.dart';

class DbHelper {
  DbHelper._();

 static final DbHelper getInstance =DbHelper._();
 static final String NOTE_TABLE = 'note';
 static final String NOTE_TABLE_ID = 'id';
 static final String NOTE_TABLE_TITLE = 'title';
 static final String NOTE_TABLE_DESC = 'desc';

 Database? myDB;

 Future<Database>getDB() async {
   if(myDB!=null){
     return myDB!;
   }else {
     myDB = await openDB();
     return myDB!;
   }
 }

 Future<Database> openDB()async{
 Directory appDir = await getApplicationDocumentsDirectory();
 String dbPath = join(appDir.path, 'note.db');
 return openDatabase(dbPath, onCreate:  (db, version){
   db.execute('create table $NOTE_TABLE ($NOTE_TABLE_ID integer primary key autoincrement, $NOTE_TABLE_TITLE text, $NOTE_TABLE_DESC text) ');
 },version: 1);
 }

 Future<bool> addNote(NoteModel note)async{
   var db = await getDB();
   int rowsEffected = await db.insert(NOTE_TABLE, note.toMap());
   return rowsEffected>0;
 }

 Future<bool> updateNote(NoteModel note)async{
   var db =await getDB();
    int rowsEffected  = await  db.update(NOTE_TABLE, note.toMap(),
        where: '$NOTE_TABLE_ID = ?', whereArgs: [note.id] );
    return rowsEffected>0;

 }

 Future<bool> deleteNote(NoteModel note)async{
     var db = await getDB();
    int rowsEffected = await db.delete(NOTE_TABLE, where: '$NOTE_TABLE_ID = ?', whereArgs: [note.id]);
    return rowsEffected>0;
 }


 Future<List<NoteModel>> fetchNote()async{
   var db =await getDB();
  List<Map<String,dynamic>> maps = await db.query(NOTE_TABLE);
  List<NoteModel> notes = [];
  for(var map in maps){
    NoteModel note = NoteModel.fromMap(map);
    notes.add(note);
  }
  return notes;
 }



}