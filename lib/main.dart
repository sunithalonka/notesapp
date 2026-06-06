import 'package:flutter/material.dart';
import 'package:sqfnotes/screens/homepage.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     theme:  ThemeData(
       elevatedButtonTheme: ElevatedButtonThemeData(
         style: ElevatedButton.styleFrom(
           backgroundColor: Colors.blue,
           foregroundColor: Colors.white,
           elevation: 5,
           shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(10)
           ),
           textStyle: TextStyle(
             fontWeight: FontWeight.bold,
             fontSize: 20
           )
         )
       )
     ),
      home: Homepage(),
    );
  }
}

