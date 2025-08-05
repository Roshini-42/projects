import 'package:auth4/bot.dart';
import 'package:auth4/ctrl/googlectrl.dart';
import 'package:auth4/ctrl/logcus.dart';
import 'package:auth4/ctrl/loginctrl.dart';
import 'package:auth4/ctrl/signinctrl.dart';
import 'package:auth4/home.dart';
import 'package:auth4/sign.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {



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
        title: Center(child: Text("Login Page")),
      ),
      body:Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Logcus(ctrl: emi,
            show:true ,
            preicon:Icon(Icons.mail),
            color: Colors.black87,
            filled: true,
            text: "enter your email",
            fillcolor: Colors.white,
            validator: (input){
              if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
              {

                return "enter a valid email";
              }
              return null;
            },),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Logcus(ctrl: pass,
            show: true,
            preicon: Icon(Icons.password),
              color: Colors.black87,
            text: "enter you password",
            validator: (input){
              if(!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch( input!))
              {
                return "enter a valid password";
              }
              return null;
            },

            ),
          ),



          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Visibility(

                  child: ElevatedButton(onPressed: ()
                  {
                    LoginCtrl.logned(
                        email: emi.text,
                        password: pass.text,
                        context: context

                    );
                  }, child: Text("Login")),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Signup()));
                }, child: Text("Sign In")),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: ()async{
             GoogleCtrl.signInWithGoogle(context);
            }, child: Text("sign in with google")),
          ),



        ],

      ) ,
    );
  }


}

// class GoogleAuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   // Sign in with Google using signInWithPopup
//   Future<User?> signInWithGoogle() async {
//     try {
//       GoogleAuthProvider authProvider = GoogleAuthProvider();
//       UserCredential userCredential = await _auth.signInWithPopup(authProvider);
//       return userCredential.user;
//     } catch (e) {
//       print("Error signing in: $e");
//       return null;
//     }
//   }
// }