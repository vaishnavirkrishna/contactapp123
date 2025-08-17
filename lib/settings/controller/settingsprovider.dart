import 'package:flutter/material.dart';

class SettingsProvider with ChangeNotifier {
  bool isDarkMode = false;

  bool get isDarkModes => isDarkMode;

  void toggleTheme() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }
}
