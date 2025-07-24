import 'package:calculator/bmi.dart';
import 'package:calculator/calt.dart';
import 'package:calculator/gst.dart';
import 'package:flutter/material.dart';

class botn extends StatefulWidget {
  const botn({super.key});

  @override
  State<botn> createState() => _botnState();
}

class _botnState extends State<botn> {
  @override

  int _index = 0;

  final pagee = [
      clatf(),
      gdtf(),
      bmt(),
  ];

  void tap(index)
  {
    setState(() {
      _index = index;
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(

    body: pagee[_index],

    bottomNavigationBar: BottomNavigationBar(
    items: [
    BottomNavigationBarItem(icon: Icon(Icons.calculate_outlined,color: Colors.black,),label: "CALC",),
    BottomNavigationBarItem(icon: Icon(Icons.currency_rupee,color: Colors.black,),label: "GST"),
    BottomNavigationBarItem(icon: Icon(Icons.monitor_weight,color: Colors.black,),label: "BMI"),

    ],
    currentIndex: _index,
    onTap: tap,
    ),

    );
  }
}
