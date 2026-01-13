import 'package:flutter_secure_storage/flutter_secure_storage.dart';
 
class SecureStorageService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  // ==================== Setters ====================

  static Future<void> setString(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  static Future<void> setBool(String key, bool value) async {
    await _storage.write(key: key, value: value.toString());
  }

  static Future<void> setInt(String key, int value) async {
    await _storage.write(key: key, value: value.toString());
  }

  static Future<void> setDouble(String key, double value) async {
    await _storage.write(key: key, value: value.toString());
  }

  static Future<void> setStringList(String key, List<String> value) async {
    // Convert list to JSON string for storage
    final jsonString = value.join(',');
    await _storage.write(key: key, value: jsonString);
  }

  // ==================== Getters ====================

  static Future<String?> getString(String key) async {
    return await _storage.read(key: key);
  }

  static Future<bool?> getBool(String key) async {
    final value = await _storage.read(key: key);
    if (value == null) return null;
    return value.toLowerCase() == 'true';
  }

  static Future<int?> getInt(String key) async {
    final value = await _storage.read(key: key);
    if (value == null) return null;
    return int.tryParse(value);
  }

  static Future<double?> getDouble(String key) async {
    final value = await _storage.read(key: key);
    if (value == null) return null;
    return double.tryParse(value);
  }

  static Future<List<String>?> getStringList(String key) async {
    final value = await _storage.read(key: key);
    if (value == null || value.isEmpty) return null;
    return value.split(',');
  }

  // ==================== Deletion ====================

  static Future<void> remove(String key) async {
    await _storage.delete(key: key);
  }

  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  // ==================== Checks ====================

  static Future<bool> containsKey(String key) async {
    final value = await _storage.read(key: key);
    return value != null;
  }

  // ==================== Additional Methods ====================

  static Future<Map<String, String>> readAll() async {
    return await _storage.readAll();
  }

  static Future<void> deleteAll() async {
    await _storage.deleteAll();
  }
}
