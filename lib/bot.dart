import 'package:auth4/home.dart';
import 'package:auth4/profile.dart';
import 'package:auth4/stack.dart';
import 'package:flutter/material.dart';

class Botn extends StatefulWidget {
  const Botn({super.key});

  @override
  State<Botn> createState() => _BotnState();
}

class _BotnState extends State<Botn> {
  int _index = 0;

  final pagee = [
   Home(),
    stack(),
  ];

  void tap(index)
  {
    setState(() {
      _index = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pagee[_index],

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.black,),label: "Home",),
          BottomNavigationBarItem(icon: Icon(Icons.person,color: Colors.black,),label: "person"),
        ],
        currentIndex: _index,
        onTap: tap,
      ),
    );
  }
}
