import 'package:flutter/material.dart';


class lstf extends StatefulWidget {
  const lstf({super.key});


  @override

  State<lstf> createState() => _lstfState();
}

class _lstfState extends State<lstf> {


  TextEditingController ctrl=TextEditingController();
  TextEditingController ctrl2=TextEditingController();
  List num=[];




  @override


  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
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

