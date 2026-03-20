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
  final prefs = await SharedPreferences.getInstance();
  final data = <String, String>{};

  for (final entry in defaults.entries) {
    data[entry.key] =
        prefs.getString(_key(role, identity, entry.key)) ?? entry.value;
  }

  return data;
}

Future<void> saveProfileData({
  required String role,
  required String identity,
  required Map<String, String> values,
}) async {
  final prefs = await SharedPreferences.getInstance();

  for (final entry in values.entries) {
    await prefs.setString(_key(role, identity, entry.key), entry.value.trim());
  }
}
