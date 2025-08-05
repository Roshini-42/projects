


import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../bot.dart';

class LoginCtrl
{


 static Future<void> logned({
    required BuildContext context,
    required String email,
    required String password,
  }) async
  {
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email, password: password);
      var user = FirebaseAuth.instance.currentUser;


      Navigator.push(context, MaterialPageRoute(builder: (context)=>Botn()));
    }catch(e)
    {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
  }



}