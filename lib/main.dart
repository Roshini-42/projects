import 'package:auth4/ctrl/auth.dart';
import 'package:auth4/ctrl/par.dart';
import 'package:auth4/ctrl/video.dart';
import 'package:auth4/firebase_options.dart';
import 'package:auth4/responsive.dart';

import 'package:auth4/splash.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ctrl/logintxt.dart';

Future <void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,

  );


  runApp(
      ChangeNotifierProvider(
      create: (context) =>ThemePr(),

      child:  MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  // @override
  // void initState() {
  //   Provider.of<Theme>(context,listen: false);
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {



    var themePro = Provider.of<ThemePr>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themePro.darkmode ? ThemeData.dark() : ThemeData.dark(),

      home:VideoPlay(),
      builder: (context, child) => ResponsiveBreakpoints.builder(
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1920, name: DESKTOP),
          const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
        child: child!,
      ),
      initialRoute: '/',

    );
  }
}

class asd extends StatefulWidget {
  const asd({super.key});

  @override
  State<asd> createState() => _asdState();
}

class _asdState extends State<asd> {


@override
  void initState() {
   load();
    super.initState();
  }

  int counterr = 0;


  load() async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();

   counterr =  (await prefs.getInt('qwe',))!;
    setState(() {

    });
  }

  void inc() async
  {


    final SharedPreferences prefs = await SharedPreferences.getInstance();

   await prefs.setInt('qwe', counterr) ?? 0;

    setState(()  {
      counterr++;

    });
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: a,
      ),
      backgroundColor: a,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          textt(text: "$counterr"),
          ElevatedButton(onPressed: inc, child: Text("data")),
          ElevatedButton(onPressed: load, child: Text("load"))

        ],
      ),
    );
  }
}





class ThemePr extends ChangeNotifier
{
 bool darkmode = true;

 ThemePr(){
   loadTheme();
 }

 void update({required bool dark}) async{
   darkmode = dark;
   notifyListeners();
   final Prefs = await SharedPreferences.getInstance();
   await Prefs.setBool('isDarkMode', darkmode);
 }
 void loadTheme()async{
   final Prefs = await SharedPreferences.getInstance();
   darkmode= Prefs.getBool('isDarkMode')?? true;
   notifyListeners();
 }



 // update({required bool dark})
 // {
 //   darkmode = dark;
 //   notifyListeners();
 // }



}