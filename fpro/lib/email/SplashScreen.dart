import 'package:flutter/material.dart';
import 'Dashboard.dart';
import 'Loginscreen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

  var user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    // TODO: implement initState

    Future.delayed(Duration(seconds: 1),(){
     if(user != null)
       {
         openDash();
       }
     else
       {
         openLogin();
       }
    });

    super.initState();
  }


  void openLogin()
  {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LogInScreen()));
  }



  void openDash()
  {
    Navigator.push(context, MaterialPageRoute(builder: (context)=>DashBoard()));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("SplashScreen")),
    );
  }
}


