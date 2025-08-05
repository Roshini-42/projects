import 'package:auth4/bot.dart';
import 'package:auth4/ctrl/logcus.dart';
import 'package:auth4/ctrl/signinctrl.dart';
import 'package:auth4/home.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {

  bool tdy=false;
  bool sev = true;


  TextEditingController emi=TextEditingController();
  TextEditingController pass=TextEditingController();
  tec(){
    setState(() {
      emi.text.isNotEmpty && pass.text.isNotEmpty ? tdy=true : tdy = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign up"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Logcus(ctrl: emi,
              show:true ,
              preicon:Icon(Icons.mail),
              text: "enter your email",
              color: Colors.black87,
              validator: (input){
                if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
                {

                  return "enter a valid email";
                }
                return null;
              },

                     ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Logcus(ctrl: pass,
              show: true,
              preicon: Icon(Icons.password),
              text: "enter you password",
              color: Colors.black87,
              validator: (input){
                if(!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch( input!))
                {
                  return "enter a valid password";
                }
                return null;
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: OutlinedButton(onPressed: (){
              Signinctrl.signed(mail: emi.text, passw: pass.text, context: context);
            }, child: Text("sign up")),
          )
        ],
      ),
    );
  }
}
