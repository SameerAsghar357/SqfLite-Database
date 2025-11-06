import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Test1Provider extends ChangeNotifier {
  final textController = TextEditingController();
  String _title = '';

  String get getTitle => _title;

  void addValue() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    // print(title);
    sp.setString('name', textController.text);
  }

  void retreiveOrDelete(bool flag) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    // print(title);
    if (flag) {
      _title = sp.getString('name') ?? '';
      notifyListeners();
    } else {
      _title = '';
      sp.clear();

      notifyListeners();
    }
    // print(_title);
  }
}
