import 'package:shared_preferences/shared_preferences.dart';

import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/constants/storage_keys.dart';

/// Non-sensitive app settings only. Never store tokens or private data here.
class PrefsStorage {
  PrefsStorage._(this._prefs);

  final SharedPreferences _prefs;

  static Future<PrefsStorage> init() async {
    final prefs = await SharedPreferences.getInstance();
    return PrefsStorage._(prefs);
  }

  String get languageCode =>
      _prefs.getString(StorageKeys.languageCode) ?? AppConstants.defaultLanguageCode;

  Future<void> setLanguageCode(String code) => _prefs.setString(StorageKeys.languageCode, code);

  bool get onboardingSeen => _prefs.getBool(StorageKeys.onboardingSeen) ?? false;

  Future<void> setOnboardingSeen({bool value = true}) =>
      _prefs.setBool(StorageKeys.onboardingSeen, value);

  bool get rememberMe => _prefs.getBool(StorageKeys.rememberMe) ?? false;

  Future<void> setRememberMe({required bool value}) =>
      _prefs.setBool(StorageKeys.rememberMe, value);
}
