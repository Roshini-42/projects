import 'package:flutter/material.dart';

class textt extends StatelessWidget {
  String text;
  textt({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 8,
      child: Container(
          width: double.infinity,
          color: Colors.green,
          child: Center(child: Text("$text"))),
    );
  }
}



class btn extends StatelessWidget {
  void Function()? inc;
  btn({super.key,required this.inc});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
          width: double.infinity,
          color: Colors.grey,
          child: OutlinedButton(onPressed: inc, child: Text("inc"))),
    );
  }
}




Color a = Colors.yellow;