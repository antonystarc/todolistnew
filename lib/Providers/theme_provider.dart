import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:todolist/Themes/dark_mode.dart';
import 'package:todolist/Themes/light_mode.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkmode = false;

  ThemeProvider() {
    _loadTheme();
  }
  ThemeData _themedata = lightmode;
  ThemeData get themedata => _themedata;
  bool get isDarkmode => _isDarkmode;

  void toggleTheme() {
    _isDarkmode = !_isDarkmode;
    Hive.box('settings').put('darkMode', _isDarkmode);
    if (_isDarkmode) {
      _themedata = darkmode;
    } else {
      _themedata = lightmode;
    }
    notifyListeners();
  }

  void _loadTheme() {
    final box = Hive.box('settings');
    _isDarkmode = box.get('darkMode', defaultValue: false);
    if (_isDarkmode) {
      _themedata = darkmode;
    } else {
      _themedata = lightmode;
    }
    notifyListeners();
  }
}
