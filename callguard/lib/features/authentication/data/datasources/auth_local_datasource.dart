import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/authentication/data/models/user_model.dart';

class AuthLocalDatasource {
  final FlutterSecureStorage _storage;

  static const _cachedUserKey = 'cached_user';
  static const _onboardingCompleteKey = 'onboarding_complete';

  AuthLocalDatasource({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  Future<void> cacheUser(UserModel user) async {
    try {
      final jsonString = jsonEncode(user.toJson());
      await _storage.write(key: _cachedUserKey, value: jsonString);
    } catch (e) {
      throw StorageException(
        'Failed to cache user data.',
        originalError: e,
      );
    }
  }

  Future<UserModel?> getCachedUser() async {
    try {
      final jsonString = await _storage.read(key: _cachedUserKey);
      if (jsonString == null || jsonString.isEmpty) return null;
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return UserModel.fromJson(json);
    } on StorageException {
      rethrow;
    } catch (e) {
      return null;
    }
  }

  Future<void> clearCache() async {
    try {
      await Future.wait([
        _storage.delete(key: _cachedUserKey),
        _storage.delete(key: _onboardingCompleteKey),
      ]);
    } catch (e) {
      throw StorageException(
        'Failed to clear auth cache.',
        originalError: e,
      );
    }
  }

  Future<void> setOnboardingComplete() async {
    await _storage.write(
      key: _onboardingCompleteKey,
      value: 'true',
    );
  }

  Future<bool> isOnboardingComplete() async {
    final value = await _storage.read(key: _onboardingCompleteKey);
    return value == 'true';
  }
}
