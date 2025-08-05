import 'package:auth4/splash.dart';
import 'package:auth4/theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class proft extends StatefulWidget {
  const proft({super.key});

  @override
  State<proft> createState() => _proftState();
}

class _proftState extends State<proft> {

  @override


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            )
        ),
        title: Text("Menu"),
        actions: [
          Icon(Icons.home),
        ],
      ),
      body:Column(
        children: [
          Card(
            elevation: 9,
            child: ListTile(

              leading: Icon(Icons.person),
              title: Text("Attendance report"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.mail),
              title: Text("mail"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.search),
              title: Text("search"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.numbers),
              title: Text("number"),
            ),
          ),
          OutlinedButton(onPressed: ()
          async {
            await FirebaseAuth.instance.signOut();
            Navigator.pushReplacement(context, MaterialPageRoute(
                builder: (context)=>Splash()));

          }, child: Text("Logout")),


        ],
      ),
    );
  }
}

