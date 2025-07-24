
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../Dashboard.dart';


class Loginctrl{




 static Future<void> LoginAccountfn(
      {required BuildContext context,
      required String email,
      required String password}) async
  {
    try{

      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password);

      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context)=>DashBoard()));


    }catch(e)
    {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }

  }
}