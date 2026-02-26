import 'package:flutter/material.dart';
import '../localization/app_language.dart';
import '../services/storage_service.dart';

class LocalizationService extends ChangeNotifier {
  final StorageService _storageService;
  AppLanguage _currentLanguage = AppLanguage.en;

  LocalizationService(this._storageService) {
    _loadLanguage();
  }

  AppLanguage get currentLanguage => _currentLanguage;
  Locale get currentLocale => _currentLanguage.locale;
  String get currentLanguageCode => _currentLanguage.code;

  Future<void> _loadLanguage() async {
    final savedLanguage = _storageService.getLanguage();
    _currentLanguage = appLanguageFromCode(savedLanguage);
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (_currentLanguage == language) return;
    
    _currentLanguage = language;
    await _storageService.saveLanguage(language.code);
    notifyListeners();
  }

  Future<void> toggleLanguage() async {
    final newLanguage = _currentLanguage == AppLanguage.en
        ? AppLanguage.ar
        : AppLanguage.en;
    await setLanguage(newLanguage);
  }
}

