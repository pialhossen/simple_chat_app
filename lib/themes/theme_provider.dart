import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_chat_app/themes/dark_mode.dart';
import 'package:simple_chat_app/themes/light_model.dart';

class ThemeProvider extends ChangeNotifier {
  // 1. Initial theme data
  ThemeData _themeData = lightMode;

  // 2. Constructor: Load the saved theme immediately when the app starts
  ThemeProvider() {
    _loadThemeFromPrefs();
  }

  ThemeData get themeData => _themeData;
  bool get isDarkMode => _themeData == darkMode;

  // 3. Toggle logic with saving
  void toggleTheme() async {
    if (_themeData == lightMode) {
      _themeData = darkMode;
      await _saveThemeToPrefs(true);
    } else {
      _themeData = lightMode;
      await _saveThemeToPrefs(false);
    }
    notifyListeners();
  }

  // 4. Save boolean to disk
  Future<void> _saveThemeToPrefs(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDark);
  }

  // 5. Load boolean from disk
  Future<void> _loadThemeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    // Default to false (Light Mode) if no data exists yet
    bool isDark = prefs.getBool('isDarkMode') ?? false;
    
    _themeData = isDark ? darkMode : lightMode;
    notifyListeners();
  }
}