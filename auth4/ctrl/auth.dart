import 'package:flutter/material.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {


  int counterr = 0;


  void inc() async
  {
    setState(()  {
      counterr++;

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Cardd(counter: "$counterr"),
         btn(btnn: inc),

        ],
      ),
    );
  }
}



class Cardd extends StatelessWidget {
  String counter;
   Cardd({super.key,required this.counter});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 9,
      child: ListTile(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Container()));
        },
        title: Center(child: Text("$counter")),
      ),
    );
  }
}


class btn extends StatelessWidget {
  void Function() btnn;
   btn({super.key,required this.btnn});

  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(onPressed: btnn, child: Text("Add"));
  }
}
