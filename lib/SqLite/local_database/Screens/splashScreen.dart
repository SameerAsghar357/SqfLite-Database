import 'dart:async';
import 'package:database/SqLite/local_database/dbProvider.dart';
import 'package:database/SqLite/local_database/Screens/noteApp.dart';
import 'package:database/SqLite/local_database/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreenNotesApp extends StatefulWidget {
  const SplashScreenNotesApp({super.key});

  @override
  State<SplashScreenNotesApp> createState() => SplashScreenNotesAppState();
}

class SplashScreenNotesAppState extends State<SplashScreenNotesApp> {
  static const String ThemeValue = 'theme';
  bool themeValue = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<Dbprovider>().getInitialNotes();
    context.read<Themeprovider>().getInitialThemeValue();

    Timer(
      Duration(seconds: 2),
      () => Navigator.pushReplacement(
        (context),
        MaterialPageRoute(builder: (context) => Noteapp()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('bulid function');
    return Scaffold(
      backgroundColor: Colors.grey.shade700,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade700,
        centerTitle: true,
        title: Text('', style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.note_add_rounded, size: 100, color: Colors.white),
            SizedBox(height: 15),
            Text(
              'Notes App',
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
            // CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
