import 'package:shared_preferences/shared_preferences.dart';

/// A service that stores and retrieves user settings.
class SharedPreferencesService {
  static const String _keyName = 'name';
  static const String _keyMode = 'mode';
  
  static Future<bool> setName(String name) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(_keyName, name);
  }

  static Future<String> getName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String name = prefs.getString(_keyName) ?? "";
    return name;
  }

  static Future<bool> getDarkMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool isDarkMode = prefs.getBool(_keyMode) ?? false;
    return isDarkMode;
  }

  static Future<bool> setDarkMode(bool isDarkMode) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setBool(_keyMode, isDarkMode);
  }

}
