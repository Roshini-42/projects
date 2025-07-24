import 'package:flutter/material.dart';

class gdtf extends StatefulWidget {
  const gdtf({super.key});

  @override
  State<gdtf> createState() => _gdtfState();
}

class _gdtfState extends State<gdtf> {
  @override
  TextEditingController ctrl1 = TextEditingController();
  TextEditingController ctrl2 = TextEditingController();


  inc()
  {

    showDialog(
      context: context,
      builder: (ctx)
      {
        double? amt= double.tryParse(ctrl1.text);
        double? tax=double.tryParse(ctrl2.text);

        double a=tax!/ 100;
        double b=a*amt!;
        double ctr =amt+b;




        return AlertDialog(
          title:  Text("Inclusive Tax "),
          content:  Text("$ctr"),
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

pgt(){

  showDialog(
    context: context,
    builder: (ctx)
    {
      double? amt= double.tryParse(ctrl1.text);
      double? tax=double.tryParse(ctrl2.text);

      double d=100+tax!;
      double e=d/100;
      double f=amt!/e;
      double g=amt-f;


      return AlertDialog(
        title:  Text("Exclusive Tax "),
        content:  Text("$g"),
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
                      child: Text("Amount"),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("GST"),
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

                  showModalBottomSheet<void>(
                    // context and builder are
                    // required properties in this widget
                    context: context,
                    builder: (BuildContext context) {
                      // we set up a container inside which
                      // we create center column and display text

                      // Returning SizedBox instead of a Container


                      double? amt= double.tryParse(ctrl1.text);
                      double? tax=double.tryParse(ctrl2.text);

                      double d=100+tax!;
                      double e=d/100;
                      double f=amt!/e;
                      double g=amt-f;
                      double h=amt-g;

                      return SizedBox(
                        height: 200,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:  <Widget>[
                              Text("INCLUSIVE"),
                              Text("Actual Amount:$amt"),
                              Text("Gst:$g"),
                              Text("Amount:$h")
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }, child: Text("Inclusive")),
              ),


              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){

                  showModalBottomSheet<void>(
                    // context and builder are
                    // required properties in this widget
                    context: context,
                    builder: (BuildContext context) {
                      // we set up a container inside which
                      // we create center column and display text

                      // Returning SizedBox instead of a Container
                      double? amt= double.tryParse(ctrl1.text);
                      double? tax=double.tryParse(ctrl2.text);

                      double a=tax!/ 100;
                      double b=a*amt!;
                      double ctr =amt+b;


                      return SizedBox(
                        height: 200,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:  <Widget>[
                              Text("EXCLUSIVE"),
                              Text("Actual Amount:$amt"),
                              Text("GST: $b"),
                              Text("Total amount:$ctr"),
                            ],
                          ),
                        ),
                      );
                    },
                  );


                }, child: Text("Exclusive")),
              ),
            ],
          )
        ],
      ),
    );
  }
}
