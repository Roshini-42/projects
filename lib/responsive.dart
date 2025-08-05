import 'package:flutter/material.dart';

class Responsive extends StatefulWidget {
  const Responsive({super.key});

  @override
  State<Responsive> createState() => _ResponsiveState();
}

class _ResponsiveState extends State<Responsive> {
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Center(
        child: Row(
         // mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Container(
              height: MediaQuery.of(context).size.height/3,
              width: MediaQuery.of(context).size.width/2.5,
              decoration: BoxDecoration(
                border: Border.all(),
                color: Colors.red,
              ),

            ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          height: MediaQuery.of(context).size.height/3,
          width: MediaQuery.of(context).size.width/2.5,
          decoration: BoxDecoration(
            border: Border.all(),
            color: Colors.red,
          ),
        ),
      ),


          ],
        ),
      ),
    );
  }
}
