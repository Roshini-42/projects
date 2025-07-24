
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'Dashboard.dart';
import 'Signupscreen.dart';
import 'controller/logincontroller.dart';
import 'package:google_sign_in/google_sign_in.dart';


class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: col(),
    );
  }
}



class col extends StatefulWidget {
  const col({super.key});

  @override
  State<col> createState() => _colState();
}

class _colState extends State<col> {

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();



  final GoogleSignIn  googleSignIn = GoogleSignIn(
    clientId:
    "299169022625-09ujc786h9uas9ngq8kn5fm7vmlq96qi.apps.googleusercontent.com",
  );

  Future<User?> signInWithGoogle(BuildContext context) async {
    FirebaseAuth _auth = FirebaseAuth.instance;
    try {
      UserCredential userCredential;
      if (kIsWeb) {
        var googleProvider = GoogleAuthProvider();
        userCredential = await _auth.signInWithPopup(googleProvider);
      } else {
        GoogleSignInAccount googleUser = (await GoogleSignIn().signIn())!;
        final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
        final googleAuthCredential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        userCredential = await _auth.signInWithCredential(googleAuthCredential);

      }
      final user = userCredential.user;
      if (user != null) {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>DashBoard()));
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextFormField(controller: email,),
        TextFormField(controller: password,),
        ElevatedButton(onPressed: (){
          Loginctrl.LoginAccountfn(
            context: context,
            email: email.text,
            password: password.text,
          );
        }, child: Text('login')),

        ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
        }, child: Text("Create account")),


        ElevatedButton(onPressed: (){
          signInWithGoogle(context);
        }, child: Text('sign in with google'))



      ],
    );
  }
}
