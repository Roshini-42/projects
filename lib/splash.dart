import 'dart:async';

import 'package:auth4/bot.dart';

import 'package:auth4/login.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  var user = FirebaseAuth.instance.currentUser;


@override
  void initState() {

  Future.delayed(Duration(seconds: 2),(){
   if(user!= null)
     {
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Botn()));
     }else
       {
         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
       }
  });

    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );

  }
}
