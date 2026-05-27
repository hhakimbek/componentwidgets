import 'package:componentwidgets/task1/task1.dart';
import 'package:componentwidgets/task2/task2.dart';
import 'package:componentwidgets/task3/task3.dart';
import 'package:componentwidgets/task4/task4.dart';
import 'package:componentwidgets/task5/task5.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Task5(),
    );
  }
}
