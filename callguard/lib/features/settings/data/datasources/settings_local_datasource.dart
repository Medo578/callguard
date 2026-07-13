import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/settings/domain/entities/app_settings_entity.dart';

class SettingsLocalDataSource {
  final FlutterSecureStorage _storage;

  SettingsLocalDataSource(this._storage);

  static const _settingsKey = 'app_settings';
  static const _darkModeKey = 'is_dark_mode';
  static const _languageKey = 'language';
  static const _notificationsKey = 'enable_notifications';
  static const _callerIdKey = 'enable_caller_id';
  static const _autoSyncKey = 'auto_sync_contacts';
  static const _anonymousKey = 'anonymous_mode';
  static const _regionKey = 'region';

  Future<AppSettingsEntity> getSettings() async {
    try {
      final data = await _storage.read(key: _settingsKey);
      if (data == null) return const AppSettingsEntity();

      final json = jsonDecode(data) as Map<String, dynamic>;
      return AppSettingsEntity(
        isDarkMode: json['isDarkMode'] as bool? ?? false,
        language: json['language'] as String? ?? 'en',
        enableNotifications: json['enableNotifications'] as bool? ?? true,
        enableCallerId: json['enableCallerId'] as bool? ?? true,
        autoSyncContacts: json['autoSyncContacts'] as bool? ?? false,
        anonymousMode: json['anonymousMode'] as bool? ?? false,
        region: json['region'] as String?,
      );
    } catch (e) {
      throw CacheException('Failed to read settings', originalError: e);
    }
  }

  Future<void> saveSettings(AppSettingsEntity settings) async {
    try {
      final json = {
        'isDarkMode': settings.isDarkMode,
        'language': settings.language,
        'enableNotifications': settings.enableNotifications,
        'enableCallerId': settings.enableCallerId,
        'autoSyncContacts': settings.autoSyncContacts,
        'anonymousMode': settings.anonymousMode,
        'region': settings.region,
      };
      await _storage.write(key: _settingsKey, value: jsonEncode(json));
    } catch (e) {
      throw CacheException('Failed to save settings', originalError: e);
    }
  }

  Future<bool> getDarkMode() async {
    final value = await _storage.read(key: _darkModeKey);
    return value == 'true';
  }

  Future<void> setDarkMode(bool value) async {
    await _storage.write(key: _darkModeKey, value: value.toString());
  }

  Future<String> getLanguage() async {
    return await _storage.read(key: _languageKey) ?? 'en';
  }

  Future<void> setLanguage(String value) async {
    await _storage.write(key: _languageKey, value: value);
  }

  Future<bool> getNotifications() async {
    final value = await _storage.read(key: _notificationsKey);
    return value != 'false';
  }

  Future<void> setNotifications(bool value) async {
    await _storage.write(key: _notificationsKey, value: value.toString());
  }

  Future<bool> getCallerId() async {
    final value = await _storage.read(key: _callerIdKey);
    return value != 'false';
  }

  Future<void> setCallerId(bool value) async {
    await _storage.write(key: _callerIdKey, value: value.toString());
  }

  Future<bool> getAutoSync() async {
    return await _storage.read(key: _autoSyncKey) == 'true';
  }

  Future<void> setAutoSync(bool value) async {
    await _storage.write(key: _autoSyncKey, value: value.toString());
  }

  Future<bool> getAnonymousMode() async {
    return await _storage.read(key: _anonymousKey) == 'true';
  }

  Future<void> setAnonymousMode(bool value) async {
    await _storage.write(key: _anonymousKey, value: value.toString());
  }

  Future<String?> getRegion() async {
    return await _storage.read(key: _regionKey);
  }

  Future<void> setRegion(String? value) async {
    if (value != null) {
      await _storage.write(key: _regionKey, value: value);
    } else {
      await _storage.delete(key: _regionKey);
    }
  }
}
