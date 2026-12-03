import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDark = false;
  bool get isDark => _isDark;

  final lightTheme = ThemeData(
      fontFamily: 'Poppins', colorSchemeSeed: const Color(0xFF353F91));
  final darkTheme = ThemeData(
      fontFamily: 'Poppins',
      colorSchemeSeed: const Color(0xFF353F91),
      brightness: Brightness.dark);

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}
