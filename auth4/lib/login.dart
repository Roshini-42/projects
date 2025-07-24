import 'package:auth4/bot.dart';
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


  final GoogleSignIn  googleSignIn = GoogleSignIn(
    clientId:
    "424317027911-5gip2s0q5iaaiuic8josl8tf74r9hrvk.apps.googleusercontent.com",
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
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Botn()));
      }
    } catch (e) {
      print(e);
    }
  }


  bool tdy=false;
bool sev = true;

TextEditingController emi=TextEditingController();
TextEditingController pass=TextEditingController();

  tec(){
    setState(() {
      emi.text.isNotEmpty && pass.text.isNotEmpty ? tdy=true : tdy = false;
    });
  }

Future<void> logned() async
{
 try{
   await FirebaseAuth.instance.signInWithEmailAndPassword(
       email: emi.text, password: pass.text);
   var user = FirebaseAuth.instance.currentUser;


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
        title: Center(child: Text("Login Page")),
      ),
      body:Column(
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
         Row(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: OutlinedButton(onPressed: logned, child: Text("Login")),),
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: OutlinedButton(onPressed: (){

                 Navigator.push(context, MaterialPageRoute(builder: (context)=>Signup()));
               }, child: Text("Sign up")),
             ),
           ],
         ),
          ElevatedButton(onPressed: ()async{
           signInWithGoogle(context);
          }, child:Text("sign in with google") )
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