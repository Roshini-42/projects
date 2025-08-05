import 'package:flutter/material.dart';


class CusTextForm extends StatelessWidget {
  Color? color;
  double? h;
  double? w;


  Icon? icon;
  String? text;
  void Function()? tap;
  
   CusTextForm({super.key, this.color,this.icon,this.text,this.tap,
     this.h,this.w

   });


  @override

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: tap,
      child: Container(
        height: h,
        width: w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color
        ),
        child: ListTile(),

      )
    );
  }
}



class ghghkj extends StatelessWidget {
  const ghghkj({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CusTextForm(
            tap: (){},
            h: 100,
            w: 100,
            color: Colors.blue,

          ),
          CusTextForm(

          ),
        ],
      ),
    );
  }
}
