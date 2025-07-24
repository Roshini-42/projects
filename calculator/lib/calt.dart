import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class clatf extends StatefulWidget {
  const clatf({super.key});

  @override
  State<clatf> createState() => _clatfState();
}

class _clatfState extends State<clatf> {
  TextEditingController ctrl1 =TextEditingController();
  String val1="",val2="",optr="";
  bool clk=false;


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        actions: [
          Icon(Icons.settings),

        ],
      ),
      body: Column(
        children: [
          TextFormField(
            controller: ctrl1,
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.autorenew_rounded,size: 30,),
              ),
              Icon(Icons.calculate_outlined,size: 30,),


            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  ElevatedButton(onPressed: (){
                   if(clk){

                   }
                  }, child: Text("AC")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="7";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="7";
                      ctrl1.text=val1;
                    }

                  }, child: Text("7")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="4";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="4";
                      ctrl1.text=val1;
                    }

                  }, child: Text("4")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="1";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="1";
                      ctrl1.text=val1;
                    }
                  }, child: Text("1")),
                  ElevatedButton(onPressed: (){}, child: Text("%")),
                ],
              ),
              Column(
                children: [
                  ElevatedButton(onPressed: (){

                  }, child: Icon(Icons.backspace_outlined)),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="8";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="8";
                      ctrl1.text=val1;
                    }

                  }, child: Text("8")),
                  ElevatedButton(onPressed: (){

                    if(clk)
                    {
                      val2+="5";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="5";
                      ctrl1.text=val1;
                    }
                  }, child: Text("5")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="2";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="2";
                      ctrl1.text=val1;
                    }

                  }, child: Text("2")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="0";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="0";
                      ctrl1.text=val1;
                    }

                  }, child: Text("0")),
                ],
              ),
              Column(
                children: [
                  ElevatedButton(onPressed: (){}, child: Text("+/-")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="9";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="9";
                      ctrl1.text=val1;
                    }

                  }, child: Text("9")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="6";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="6";
                      ctrl1.text=val1;
                    }

                  }, child: Text("6")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+="3";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+="3";
                      ctrl1.text=val1;
                    }

                  }, child: Text("3")),
                  ElevatedButton(onPressed: (){
                    if(clk)
                    {
                      val2+=".";
                      ctrl1.text=val2;
                    }else
                    {
                      val1+=".";
                      ctrl1.text=val1;
                    }
                  }, child: Text(".")),
                ],
              ),
              Column(
                children: [
                  ElevatedButton(onPressed: (){
                    ctrl1.text="/";
                    optr="/";
                    clk=true;

                  }, child: Text("/")),
                  ElevatedButton(onPressed: (){
                    ctrl1.text="*";
                    optr="*";
                    clk=true;


                  }, child: Text("*")),
                  ElevatedButton(onPressed: (){
                    ctrl1.text="-";
                    optr="-";
                    clk=true;

                  }, child: Text("-")),
                  ElevatedButton(onPressed: (){
                    ctrl1.text="+";
                    optr="+";
                    clk=true;

                  }, child: Text("+")),
                  ElevatedButton(onPressed: (){
                 if(optr== "+")
                   {
                     double a=double.parse(val1);
                     double b=double.parse(val2);

                     double res=a+b;
                     ctrl1.text=res.toString();
                   }
                 if(optr== "-")
                 {
                   double a=double.parse(val1);
                   double b=double.parse(val2);

                   double res=a-b;
                   ctrl1.text=res.toString();
                 }
                 if(optr== "/")
                 {
                   double a=double.parse(val1);
                   double b=double.parse(val2);

                   double res=a/b;
                   ctrl1.text=res.toString();
                 }
                 if(optr== "*")
                 {
                   double a=double.parse(val1);
                   double b=double.parse(val2);

                   double res=a*b;
                   ctrl1.text=res.toString();
                 }

                  }, child: Text("=")),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
