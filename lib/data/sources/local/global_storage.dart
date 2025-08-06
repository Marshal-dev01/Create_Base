import 'dart:ui';

import 'package:shared_preferences/shared_preferences.dart';

class GlobalStorageKey {
  const GlobalStorageKey._();

  /// Keys for storing data in global storage
  static const accessToken = 'access_token';
  static const userId = 'user_id';
  static const darkMode = 'dark_mode';
  static const languageCode = 'language_code';
}

abstract class GlobalStorage {
  Future<void> init();

  Future<void> saveAccessToken(String token);
  Future<String?> get accessToken;
  Future<void> saveUserId(String userId);
  Future<String?> get userId;
  Future<void> clear();
  bool get darkMode;
  set darkMode(bool value);
  Locale get locale;
  set locale(Locale locale);
}

class GlobalStorageImpl implements GlobalStorage {
  late SharedPreferences _prefs;

  @override
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get prefs {
    return _prefs;
  }

  @override
  Future<void> saveAccessToken(String token) async {
    await prefs.setString(GlobalStorageKey.accessToken, token);
  }

  @override
  Future<String?> get accessToken async {
    return prefs.getString(GlobalStorageKey.accessToken);
  }

  @override
  Future<void> saveUserId(String userId) async {
    await prefs.setString(GlobalStorageKey.userId, userId);
  }

  @override
  Future<String?> get userId async {
    return prefs.getString(GlobalStorageKey.userId);
  }

  @override
  Future<void> clear() async {
    await prefs.clear();
  }

  @override
  bool get darkMode {
    return _prefs.getBool(GlobalStorageKey.darkMode) ?? false;
  }

  @override
  set darkMode(bool isDarkMode) {
    _prefs.setBool(GlobalStorageKey.darkMode, isDarkMode);
  }

  @override
  Locale get locale {
    String languageCode =
        _prefs.getString(GlobalStorageKey.languageCode) ?? 'en';
    return Locale(languageCode);
  }

  @override
  set locale(Locale locale) {
    _prefs.setString(GlobalStorageKey.languageCode, locale.languageCode);
  }
}
