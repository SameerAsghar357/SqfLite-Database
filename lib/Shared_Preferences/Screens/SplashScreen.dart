// ignore_for_file: unused_import
import 'dart:async';
import 'dart:math';
import 'package:database/Shared_Preferences/Screens/login.dart';
import 'package:database/Shared_Preferences/rounded_Button.dart';
import 'package:database/Shared_Preferences/Screens/test1.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => SplashscreenState();
}

class SplashscreenState extends State<Splashscreen> {
  bool loading = false;

  static const String KEYLOGIN = 'login';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter HomePage', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        elevation: 1,
      ),
      body: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Splash Screen', style: TextStyle(fontSize: 30)),
              SizedBox(height: 20),
              // splashScreenButton(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    whereToGo();
  }

  void whereToGo() async {
    SharedPreferences sp = await SharedPreferences.getInstance();

    var isLoggedin = sp.getBool(KEYLOGIN);

    Timer(Duration(seconds: 2), () {
      if (isLoggedin != null) {
        if (isLoggedin == true) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Test1()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginPage()),
          );
        }
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
        );
      }
    });
  }
}
