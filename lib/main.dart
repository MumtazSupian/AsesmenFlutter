import 'package:flutter/material.dart';
import 'package:widget_dasar/study_case.dart';
// import 'package:widget_dasar/day_1.dart';
// import 'package:widget_dasar/belajar_listview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget Dasar PPLG 5',
      debugShowCheckedModeBanner: false,
      home: StudyCase(),
    );
  }
}
