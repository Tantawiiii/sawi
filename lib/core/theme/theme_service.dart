import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ThemeService extends ChangeNotifier {
  final StorageService _storage;
  bool _isDarkMode = false;

  ThemeService(this._storage) {
    _loadTheme();
  }

  bool get isDarkMode => _isDarkMode;
  ThemeMode get themeMode =>
      _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void _loadTheme() {
    final saved = _storage.getThemeMode();
    _isDarkMode = saved == 'dark';
  }

  Future<void> setDarkMode(bool value) async {
    if (_isDarkMode == value) return;
    _isDarkMode = value;
    await _storage.saveThemeMode(value ? 'dark' : 'light');
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    await setDarkMode(!_isDarkMode);
  }
}
