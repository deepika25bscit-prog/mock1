import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageKeys {
  static const String users = 'sentora_users_v1';
  static const String session = 'sentora_session_v1';
  static const String themeMode = 'sentora_theme_v1';
  static const String notifications = 'sentora_notifications_v1';
  static String progressFor(String userId) => 'sentora_progress_v1_$userId';
}

/// Persistent local key-value storage wrapper backed by SharedPreferences.
class LocalStorage {
  static SharedPreferences? _prefs;

  static Future<SharedPreferences> _instance() async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  static Future<String?> getString(String key) async {
    final prefs = await _instance();
    return prefs.getString(key);
  }

  static Future<void> setString(String key, String value) async {
    final prefs = await _instance();
    await prefs.setString(key, value);
  }

  static Future<void> remove(String key) async {
    final prefs = await _instance();
    await prefs.remove(key);
  }

  static Future<Map<String, dynamic>?> getJsonMap(String key) async {
    final raw = await getString(key);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {}
    return null;
  }

  static Future<List<dynamic>> getJsonList(String key) async {
    final raw = await getString(key);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List<dynamic>) return decoded;
    } catch (_) {}
    return [];
  }

  static Future<void> setJson(String key, Object value) async {
    await setString(key, jsonEncode(value));
  }
}
