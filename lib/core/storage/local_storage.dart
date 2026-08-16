import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static bool? getBool(String key) => _prefs?.getBool(key);
  static Future<void> setBool(String key, bool value) async =>
      _prefs?.setBool(key, value);

  static List<String>? getStringList(String key) => _prefs?.getStringList(key);
  static Future<void> setStringList(String key, List<String> value) async =>
      _prefs?.setStringList(key, value);
}
