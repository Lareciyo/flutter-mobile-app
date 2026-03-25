import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  bool _isDarkMode = false;
  
  // A getter to let the app see if we are in dark mode
  bool get isDarkMode => _isDarkMode;

  // The function to flip the switch and tell the app to re-draw
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners(); // This is the magic "wake up" call for the UI
  }
}