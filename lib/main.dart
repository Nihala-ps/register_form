import 'package:flutter/material.dart';
import 'package:my_flutter_program/alertdialog.dart';
import 'package:my_flutter_program/gridviewbuilder.dart';
import 'package:my_flutter_program/home.dart';
import 'package:my_flutter_program/listviewbuilder.dart';
import 'package:my_flutter_program/navbar.dart';
import 'package:my_flutter_program/textformfield.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: RegistrationPage(),
    );
  }
}
