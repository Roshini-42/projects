import 'package:auth4/bot.dart';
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

  Future<void> signed() async
  {
    try
        {
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
              email: emi.text, password: pass.text);
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Botn()));
        }catch(e)
    {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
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
            child: TextFormField(
              controller: emi,
              onChanged: (i){
                tec();
              },
              validator: (input)
              {
                if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
                {

                  return "enter a valid email";
                }
                return null;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                icon: Icon(Icons.email),
                hintText: "Enter your email",
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              keyboardType: TextInputType.emailAddress,
              controller: pass,
              onChanged:(i){
                setState(() {
                  tec();
                });
              },

              validator: (input)
              {
                if(!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch( input!))
                {
                  return "enter a valid password";
                }
                return null;
              },
              obscureText: sev,
              decoration: InputDecoration(
                icon: Icon(Icons.password),
                suffixIcon: IconButton(onPressed: (){
                  setState(() {
                    sev= !sev;

                  });
                }, icon: Icon(sev ? Icons.visibility : Icons.visibility_off)),
                hintText: "enter your password",
                border: OutlineInputBorder(),
              ),
            ),
          ),


          Padding(
            padding: const EdgeInsets.all(8.0),
            child: OutlinedButton(onPressed: signed, child: Text("sign up")),
          )
        ],
      ),
    );
  }
}
