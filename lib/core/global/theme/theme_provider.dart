
import 'package:flutter/material.dart';
class ThemeProvider extends ChangeNotifier
{
   ThemeMode _themeMode = ThemeMode.light;
  // getter method return light theme
  ThemeMode get themeMode => _themeMode;
  // getter method return dark theme
  bool get isDarkMode => _themeMode ==  ThemeMode.dark;
  // toggle method switch between light  and dark themes
  void toggleTheme(bool isOn)
  {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
      notifyListeners();
  }

}