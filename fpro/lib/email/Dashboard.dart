
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'SplashScreen.dart';



class DashBoard extends StatefulWidget {
  const DashBoard({super.key});

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {


  var user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text(user?.email ?? 'null'.toString())),

          ElevatedButton(
              onPressed: () async{

           await FirebaseAuth.instance.signOut();

            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context)=>Splashscreen()));

          }, child: Text('SignOut')),
        ],
      ),
    );
  }
}
