import 'package:flutter/material.dart';

class checkingpage extends StatefulWidget {
  const checkingpage({super.key});

  @override
  State<checkingpage> createState() => checkingpageState();
}

class checkingpageState extends State<checkingpage> {


  @override
  Widget build(BuildContext context) {
    debugPrint('bulid function');
    return Scaffold(
      backgroundColor: Colors.grey.shade700,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade700,
        centerTitle: true,
        title: Text('right here', style: TextStyle(color: Colors.white)),
      ),
      body: Center(
      ),
    );
  }
}
