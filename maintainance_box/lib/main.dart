import 'package:flutter/material.dart';
import 'package:maintainance_box/home.dart';
import 'package:maintainance_box/home1.dart';
import 'package:maintainance_box/home_page.dart';
import 'package:maintainance_box/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Home1(),
    );
  }
}
