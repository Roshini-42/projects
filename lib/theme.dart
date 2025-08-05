import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class theme extends StatefulWidget {
  String them;
  theme({super.key,required this.them});

  @override
  State<theme> createState() => _themeState();
}

class _themeState extends State<theme> {
  bool dark=true;

  void initState(){
    super.initState();
    loadTheme();
  }

  void loadTheme() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      dark=prefs.getBool('isDark')?? true;
    });
  }

  void saveTheme(bool value) async {
    SharedPreferences prefs= await SharedPreferences.getInstance();
    await prefs.setBool('isDark', value);
  }



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Switch(value: dark, onChanged: (value)
            {
              setState(() {
                dark = value;
              });
            })
          ],
        ),
      ),
      theme:dark ? ThemeData.dark() : ThemeData.light(),

    );
  }
}
