import 'package:flutter/foundation.dart';

import '../models/app_theme_mode.dart';

class AppState extends ChangeNotifier {
  AppThemeMode _themeMode = AppThemeMode.light;
  String _username = 'fellah salah';
  String _bio = 'Mobile student building polished Flutter experiences.';

  AppThemeMode get themeMode => _themeMode;
  String get username => _username;
  String get bio => _bio;

  void updateTheme(AppThemeMode themeMode) {
    if (_themeMode == themeMode) {
      return;
    }
    _themeMode = themeMode;
    notifyListeners();
  }

  void updateUsername(String username) {
    _username = username.trim().isEmpty ? 'Anonymous Student' : username.trim();
    notifyListeners();
  }

  void updateBio(String bio) {
    _bio = bio.trim().isEmpty
        ? 'Add a short bio from the settings screen.'
        : bio.trim();
    notifyListeners();
  }
}
