import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool isDark = true; // mặc định dark

  ThemeMode get currentTheme => isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    isDark = !isDark;
    notifyListeners();
  }
}
