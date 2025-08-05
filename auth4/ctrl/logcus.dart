

import 'package:flutter/material.dart';

class Logcus extends StatelessWidget {
  final Color? fillcolor;
  Color ? color;
  Icon ? preicon;
  Icon ? surfixicon;
  void Function()? tap;
  TextEditingController? ctrl;
  FormFieldValidator<String?>? validator;
  ValueChanged<String>? onCh;
  bool show  = true;
  String ? text;
  Text ? textt;
  final bool onsec;
  Border ? border;
  Decoration? decoration;
  final bool filled;
  final EdgeInsetsGeometry? padding;






  Logcus({super.key,
     this.color,
     this.preicon,this.surfixicon,
     this.ctrl,
    this.validator,
     this.tap,
     this.text,
     this.textt,
     this.onsec=false,
     this.border,
     this.onCh,
     required this.show,
     this.decoration,
     this.padding,
     this.fillcolor=Colors.white,
    this.filled=true,

   });



  @override
  Widget build(BuildContext context) {
    return InkWell(
    onTap: tap,
      child: Visibility(
        visible:show ,
        child: TextFormField(
          // keyboardType: TextInputType.emailAddress,
         controller: ctrl,
          // onChanged:,
           validator: validator,
           obscureText: onsec,
          onChanged: onCh,
          style: TextStyle(color: color),
          decoration: InputDecoration(
            // enabledBorder: ,
            //   focusedBorder: ,
            //   errorBorder: ,
              prefixIcon:preicon ,
              suffixIcon:surfixicon,
              filled: true,
              fillColor: Colors.white,
              hintText: text,
               border: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(5),
               ),
              // filled: ,
              // fillColor: ,
          ),
        ),


      ),
    );
  }
}
