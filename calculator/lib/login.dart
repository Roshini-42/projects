import 'package:flutter/material.dart';

class Asdt extends StatefulWidget {
  const Asdt({super.key});

  @override
  State<Asdt> createState() => _AsdtState();
}

class _AsdtState extends State<Asdt> {

  TextEditingController ctrl=TextEditingController();
  List<int> modfy=[1,2,3,4];

   maxi(){

     showDialog(
       context: context,
       builder: (ctx)
       {

         modfy.sort();
         var a=modfy.last;

         return AlertDialog(
           title:  Text("Maximum value"),
           content:  Text("$a"),
           actions: <Widget>[
             TextButton(
               onPressed: () {
                 Navigator.of(ctx).pop();
               },
               child: const Text("okay"),
             ),
           ],
         );
       },
     );
   }

  minimum(){

    showDialog(
      context: context,
      builder: (ctx)
      {
        modfy.sort();
        var b=modfy.first;

        return AlertDialog(
          title:  Text("Minimum value"),
          content:  Text("$b"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text("okay"),
            ),
          ],
        );
      },
    );
        }

       redc(){

         showDialog(
           context: context,
           builder: (ctx)
           {

               List <int> c=modfy.where((min)=> min<5).toList();
               print(c);

             return AlertDialog(
               title:  Text("Minimum value"),
                content:  Text("$c"),
               actions: <Widget>[
                 TextButton(
                   onPressed: () {
                     Navigator.of(ctx).pop();
                   },
                   child: const Text("okay"),
                 ),
               ],
             );
           },
         );
       }

  inc()
  {
    showDialog(
      context: context,
      builder: (ctx)
      {
        modfy.sort();

        return AlertDialog(
          title:  Text("Ascending"),
          content:  Text("$modfy"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text("okay"),
            ),
          ],
        );
      },
    );
  }
  png(){
    showDialog(
      context: context,
      builder: (ctx)
      {
         modfy.sort();
         // var a = [1,3,2];
         // a.sort();
        var t =  modfy.reversed;
       //a  modfy.reversed;

         // print(t);

        return AlertDialog(
          title:  Text("Descending "),
          content:  Text("$t"),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text("okay"),
            ),
          ],
        );
      },
    );
  }

sam(){

}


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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(onPressed: (){
              setState(() {
                 // modfy.add(ctrl.text);

              });
              }, child: Text("ok",style: TextStyle(fontSize: 10))),
              ElevatedButton(onPressed: (){

                setState(() {
                  maxi();


                });

              }, child: Text("Maximum Value",style: TextStyle(fontSize: 10),)),
              ElevatedButton(onPressed: (){
                setState(() {
                  minimum();
                });
              }, child: Text("Minimum Value",style: TextStyle(fontSize: 10))),
            ],
          ),
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
             ElevatedButton(onPressed: (){

              setState(() {
                inc();
              });

             }, child: Text("Ascending",style: TextStyle(fontSize: 10))),
             ElevatedButton(onPressed: (){
               setState(() {
                 png();
               });

             }, child: Text("Descending",style: TextStyle(fontSize: 10))),
             ElevatedButton(onPressed: (){
               setState(() {
                 redc();
               });

             }, child: Text("value<5",style: TextStyle(fontSize: 10))),
           ],
         ),
        SizedBox(
            height: 350,
            child: ListView.builder(

                scrollDirection: Axis.vertical,
                itemCount:modfy.length,
                itemBuilder: (BuildContext , index) {
                  // return
                    // Text(modfy[index]);
                }
            ),
        ),

        ],
      ),
    );
  }
}
