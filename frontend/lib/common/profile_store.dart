import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

String _safeIdentity(String raw) {
  return raw.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_').toLowerCase();
}

String _key(String role, String identity, String field) {
  return 'profile_${role}_${_safeIdentity(identity)}_$field';
}

Future<Map<String, String>> loadProfileData({
  required String role,
  required String identity,
  required Map<String, String> defaults,
}) async {
  final data = <String, String>{...defaults};

  try {
    final prefs = await SharedPreferences.getInstance().timeout(
      const Duration(seconds: 2),
      onTimeout: () {
        debugPrint('SharedPreferences timeout in loadProfileData');
        throw Exception('Timeout');
      },
    );

    for (final entry in defaults.entries) {
      final value = prefs.getString(_key(role, identity, entry.key));
      if (value != null) {
        data[entry.key] = value;
      }
    }
  } catch (e) {
    debugPrint('Failed to load profile data (using defaults): $e');
    // Return defaults if storage fails
  }

  return data;
}

Future<void> saveProfileData({
  required String role,
  required String identity,
  required Map<String, String> values,
}) async {
  try {
    final prefs = await SharedPreferences.getInstance().timeout(
      const Duration(seconds: 2),
      onTimeout: () {
        debugPrint('SharedPreferences timeout in saveProfileData');
        throw Exception('Timeout');
      },
    );

    for (final entry in values.entries) {
      await prefs.setString(
        _key(role, identity, entry.key),
        entry.value.trim(),
      );
    }
  } catch (e) {
    debugPrint('Failed to save profile data (non-blocking): $e');
    // Continue anyway - profile can still be edited, just not persisted
  }
}
