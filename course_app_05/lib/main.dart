import 'package:course_app_05/text_field_use.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    darkTheme: ThemeData.dark(useMaterial3: true),
    home:
     Scaffold(
      appBar: AppBar(
        title: const Text('Text Field Use'),
        backgroundColor: Colors.blue,
      ),
      body: TextFieldUse(),
    ),
  ));
}