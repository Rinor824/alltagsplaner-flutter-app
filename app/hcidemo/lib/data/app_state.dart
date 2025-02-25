import 'package:flutter/material.dart';
import 'package:hcidemo/data/services/shared_preferences_service.dart';

import '../domain/settings.dart';

class AppState extends ChangeNotifier {
  late Settings _settings;

  Future initialize() async {
    // put any initialization code here
    var name = await SharedPreferencesService.getName();
    var isDarkMode = await SharedPreferencesService.getDarkMode();
    _settings = Settings(name: name, isDarkMode: isDarkMode);
  }
    
  Settings getSettings() {
    return _settings;
  }

  void updateSettings(String name, bool isDarkMode) {
    _settings = _settings.copyWith(name: name, isDarkMode: isDarkMode);
    notifyListeners();
  }
}