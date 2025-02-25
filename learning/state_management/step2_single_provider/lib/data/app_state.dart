import 'package:flutter/material.dart';
import 'package:hcidemo/data/services/shared_preferences_service.dart';

class AppState extends ChangeNotifier {
  bool _isDarkMode = false;
  String _name = '';

  Future initialize() async {
    // put any initialization code here
    _name = await SharedPreferencesService.getName();
    _isDarkMode = await SharedPreferencesService.getDarkMode();
    notifyListeners();
  }
    
  String getName() => _name;
  bool isDarkMode() => _isDarkMode;

  Future setName(String name) async {
    _name = name;
    await SharedPreferencesService.setName(name);
    notifyListeners();
  }

  Future setDarkMode(bool isDarkMode) async {
    _isDarkMode = isDarkMode;
    await SharedPreferencesService.setDarkMode(isDarkMode);
    notifyListeners();
  }
}
