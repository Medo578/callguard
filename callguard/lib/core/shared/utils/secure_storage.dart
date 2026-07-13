import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
      keyCipherAlgorithm: KeyCipherAlgorithm.RSA_ECB_PKCS1Padding,
      storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
  );
  
  static Future<void> write({required String key, required String value}) async {
    await _storage.write(key: key, value: value);
  }
  
  static Future<String?> read({required String key}) async {
    return await _storage.read(key: key);
  }
  
  static Future<void> delete({required String key}) async {
    await _storage.delete(key: key);
  }
  
  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
  
  static Future<bool> containsKey({required String key}) async {
    return await _storage.containsKey(key: key);
  }
  
  static Future<Map<String, String>> readAll() async {
    return await _storage.readAll();
  }
}