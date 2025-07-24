import 'package:flutter/material.dart';

class bmt extends StatefulWidget {
  const bmt({super.key});

  @override
  State<bmt> createState() => _bmtState();
}

class _bmtState extends State<bmt> {
  @override

TextEditingController ctrl1=TextEditingController();
TextEditingController ctrl2=TextEditingController();
  Color myColor = Colors.transparent;
bme(){
  showDialog(
    context: context,
    builder: (ctx)
    {
      double hgt=double.parse(ctrl1.text);
      double wgt=double.parse(ctrl2.text);

      double a=hgt*hgt;
      double b=wgt/a;
      if(b<18.5){
        myColor = Colors.grey;
      }
      else if (b>= 18.5 && b <= 24.9) {
        myColor = Colors.green;
      }

      // Overweight
      else if (b >= 25 && b <= 29.9) {
        myColor = Colors.yellow;
      }

      // Obese
      else if (b >= 30 && b <= 34.9) {
        myColor = Colors.orange;
      }

      // Extreme
      else if (b >= 35) {
        myColor = Colors.red;
      }

      return AlertDialog(
        title:  Text("BMI Calculator "),
        content:  Text("$b"),
        backgroundColor: myColor,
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

  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(

        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Column(
                children: [
                  SizedBox(
                    height: 60,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("Height"),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Weight"),
                  ),
                ],
              ),
              Column(

                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 280,

                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          suffixText: "m",
                          suffixStyle:TextStyle(color: Colors.grey),
                          border: OutlineInputBorder(),
                        ),
                        controller: ctrl1,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 280,
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        suffixText: "Kg",
                        suffixStyle: TextStyle(color: Colors.grey),
                        border: OutlineInputBorder(),
                      ),
                      controller: ctrl2,

                    ),
                  )
                ],
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){
                  bme();
                }, child: Text("Calculate")),
              ),
            ],
          ),
          SizedBox(
            height: 250,
          ),
          Row(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Text("Under Weight"),
                ],
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.green,
                      ),
                    ),
                  ),
                  Text("Normal"),
                ],
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.yellow,
                      ),
                    ),
                  ),
                  Text("Over Weight"),
                ],
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                      ),
                    ),
                  ),
                  Text("Obese"),
                ],
              ),
              Column(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.red,
                    ),
                  ),
                  Text("Extreme"),
                ],
              ),

            ],
          )
        ],
      ),
    );
  }
}
