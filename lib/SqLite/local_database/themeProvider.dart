import 'package:database/SqLite/local_database/Screens/splashScreen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Themeprovider extends ChangeNotifier {
  bool _theme = false;

  void getInitialThemeValue() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    _theme = sp.getBool(SplashScreenNotesAppState.ThemeValue) ?? false;
    notifyListeners();
  }

  void ChangeTheme(bool newValue) {
    _theme = newValue;
    notifyListeners();
  }

  bool getThemeValue() => _theme;
}
