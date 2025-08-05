import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../bot.dart';


class Signinctrl
{
   static Future<void> signed({
    required String mail,
    required  String passw,
    required BuildContext context
}) async
  {
    try
    {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email:mail, password: passw);
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Botn()));
    }catch(e)
    {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
  }
}