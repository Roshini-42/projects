import 'package:auth4/splash.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var user = FirebaseAuth.instance.currentUser;
  TextEditingController ctrl=TextEditingController();
  TextEditingController ctrl2=TextEditingController();
  TextEditingController ctrl3=TextEditingController();
  
  List num=[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       title: Text("Home page"),
     ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(user!.email.toString()),
          ),
          TextFormField(
            controller: ctrl3,
            decoration: InputDecoration(
              border: OutlineInputBorder()
            ),
          ),

          TextFormField(
            controller: ctrl,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
            ),
          ),
          ElevatedButton(onPressed: (){
            setState(() {
              num.add(ctrl.text);
            });

          }, child: Text("click")),

          SizedBox(
            height: 350,
            child: ListView.builder(

              scrollDirection: Axis.vertical,
              itemCount: num.length,
              itemBuilder: (BuildContext , index) {

                return  Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                      height: 40,color: Colors.red,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          InkWell(child: Text(num[index]),
                            onTap: (){
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => third(title: num[index]),
                                ),
                              );
                            },
                          ),

                          InkWell(
                              onTap: (){

                                showDialog(context: context,
                                    builder: (context)
                                    {
                                      return AlertDialog(
                                        title: TextFormField(controller: ctrl2,),
                                        actions: [
                                          OutlinedButton(onPressed: (){

                                            setState(() {
                                              num[index] = ctrl2.text;
                                            });

                                            Navigator.pop(context);

                                          }, child: Text("update")),
                                        ],
                                      );
                                    });
                              },
                              child: Icon(Icons.edit)),
                          InkWell(
                              onTap: (){
                                setState(() {
                                  num.removeAt(index);
                                });
                              },
                              child: Icon(Icons.delete)),
                        ],
                      )),
                );
              },

            ),
          ),


        ],
      ),
    );
  }
}
class third extends StatefulWidget {
  const third ({Key? key, required this.title}) : super(key: key);
  final String title;
  @override

  State<third> createState() => _thirdState();
}

class _thirdState extends State<third> {

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      body: Text(
        "${widget.title}",
        style: TextStyle(
          fontSize: 40,
        ),
      ),
    );
  }
}