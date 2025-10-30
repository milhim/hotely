import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  // Private constructor
  SharedPref._internal();

  // Singleton instance
  static final SharedPref _instance = SharedPref._internal();

  static SharedPref get instance => _instance;

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // Save a simple value
  Future<bool> setString(String key, String value) async {
    return await _prefs?.setString(key, value) ?? false;
  }

  // Get a simple value
  String? getString(String key) {
    return _prefs?.getString(key);
  }

  // Save any object
  Future<bool> setObject(String key, Map<String, dynamic> object) async {
    String jsonString = jsonEncode(object);
    return await _prefs?.setString(key, jsonString) ?? false;
  }

  // Get any object
  T? getObject<T>(String key, T Function(Map<String, dynamic>) fromJson) {
    String? jsonString = _prefs?.getString(key);
    if (jsonString == null) return null;

    Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    return fromJson(jsonMap);
  }

  Future<bool?> remove(String key) async {
    return await _prefs?.remove(key);
  }
}
