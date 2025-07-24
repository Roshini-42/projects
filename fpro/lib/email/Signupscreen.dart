
import 'package:flutter/material.dart';

import 'controller/Signupcontroller.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {


  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextFormField(controller: email,),
          TextFormField(controller: password,),
          ElevatedButton(onPressed: (){
           Signctrl.createAccount(
             context: context,
             email: email.text,
               password: password.text,

           );

          }, child: Text('Signup')),
        ],
      ),
    );
  }
}
