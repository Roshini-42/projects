import 'package:calculator/bmi.dart';
import 'package:calculator/botnavi.dart';
import 'package:calculator/calt.dart';
import 'package:calculator/gst.dart';
import 'package:calculator/login.dart';
import 'package:calculator/lst.dart';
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
     debugShowCheckedModeBanner: false,
      home:Asdt(),
    );
  }
}
