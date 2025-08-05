
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  
  List<String> num=[];

  add(){
    String text1=ctrl.text;
    String text2=ctrl3.text;

    num.add("$text1 \n $text2");

    setState(() {


    });
    _saveItems();

  }

  route(String data){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>third(title: data,))).
    then((editValue){
      setState(() {
        num[num.indexWhere((element)=>element==data)]=editValue;
      });
    });

  }

  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      num = prefs.getStringList('myListViewData') ?? [];
    });
  }

  Future<void> _saveItems() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('myListViewData', num);
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       title: Text("Home page"),
     ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(user!.email.toString()),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl,
                decoration: InputDecoration(
                  icon: Icon(Icons.person),
                  hintText: "enter your name",
                  border: OutlineInputBorder()
                ),
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl3,
                decoration: InputDecoration(
                  icon: Icon(Icons.password),
                  hintText: "enter your password",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: add, child: Text("click")),
            ),
        
            SizedBox(
              height: 350,
              child: ListView.builder(
        
                scrollDirection: Axis.vertical,
                itemCount: num.length,
                itemBuilder: (BuildContext , index) {
        
                  return  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      color: Colors.cyan,
                      child: ListTile(
                        onTap: (){
                          route(num[index]);
                        },
                        title: Text(num[index]),
                        trailing: InkWell
                          (
                            onTap: (){
                              setState(() {
                                num.removeAt(index);
                              });
                            },
                            child: Icon(Icons.delete)),
                      ),
                        ),
                  );
                },
        
              ),
            ),
        
        
          ],
        ),
      ),
    );
  }
}
class third extends StatefulWidget {
  String title;
  third ({Key? key, required this.title});
  @override

  State<third> createState() => _thirdState();
}

class _thirdState extends State<third> {
TextEditingController ctrl4=TextEditingController();
TextEditingController ctrl5=TextEditingController();


void initState(){
  List a=widget.title.split("\n");
  
  ctrl4=TextEditingController(text:a[0]);
  ctrl5=TextEditingController(text: a[1]);
  
  super.initState();
  
}

  @override


  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(controller: ctrl4,
            decoration: InputDecoration(
              icon: Icon(Icons.person),
              border: OutlineInputBorder(),
            ),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(controller: ctrl5,
            decoration: InputDecoration(
              icon: Icon(Icons.password),
              border: OutlineInputBorder(),
            ),),
          ),
          ElevatedButton(onPressed: (){
            String editValue= "${ctrl4.text}\n${ctrl5.text}";
            Navigator.pop(context,editValue);

          }, child: Text("update"))
        ],
      )
    );
  }
}