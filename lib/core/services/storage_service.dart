import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/login/models/company_user_model.dart';


class StorageService {
  static const String _keyAccessToken = 'access_token';
  static const String _keyRefreshToken = 'refresh_token';
  static const String _keyUser = 'user_data';
  static const String _keyLanguage = 'app_language';
  static const String _keyThemeMode = 'app_theme_mode';

  final SharedPreferences _prefs;

  StorageService(this._prefs);

  // Access Token
  Future<void> saveAccessToken(String token) async {
    await _prefs.setString(_keyAccessToken, token);
  }

  String? getAccessToken() {
    return _prefs.getString(_keyAccessToken);
  }

  // Refresh Token
  Future<void> saveRefreshToken(String token) async {
    await _prefs.setString(_keyRefreshToken, token);
  }

  String? getRefreshToken() {
    return _prefs.getString(_keyRefreshToken);
  }

  // User Data
  Future<void> saveUser(CompanyUserModel user) async {
    await _prefs.setString(_keyUser, jsonEncode(user.toJson()));
  }

  CompanyUserModel? getUser() {
    final userJson = _prefs.getString(_keyUser);
    if (userJson == null) return null;
    try {
      return CompanyUserModel.fromJson(jsonDecode(userJson));
    } catch (e) {
      return null;
    }
  }

  Future<void> saveToken(String token) async {
    await saveAccessToken(token);
  }

  String? getToken() {
    return getAccessToken();
  }

  // Clear all auth data
  Future<void> clearAuthData() async {
    await _prefs.remove(_keyAccessToken);
    await _prefs.remove(_keyRefreshToken);
    await _prefs.remove(_keyUser);
  }

  Future<void> removeToken() async {
    await clearAuthData();
  }

  // Language
  Future<void> saveLanguage(String languageCode) async {
    await _prefs.setString(_keyLanguage, languageCode);
  }

  String getLanguage() {
    return _prefs.getString(_keyLanguage) ?? 'en'; // Default to English
  }

  // Theme mode: 'light' | 'dark'
  Future<void> saveThemeMode(String mode) async {
    await _prefs.setString(_keyThemeMode, mode);
  }

  String getThemeMode() {
    return _prefs.getString(_keyThemeMode) ?? 'light'; // Default to light
  }
}
