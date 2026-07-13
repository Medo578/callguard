import 'package:callguard/core/shared/errors/failure.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/settings/domain/entities/app_settings_entity.dart';
import 'package:callguard/features/settings/domain/repositories/settings_repository.dart';
import 'package:callguard/features/settings/data/datasources/settings_local_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource _localDataSource;

  SettingsRepositoryImpl(this._localDataSource);

  @override
  Future<AppSettingsEntity> getSettings() async {
    try {
      return await _localDataSource.getSettings();
    } on AppException catch (e) {
      throw CacheFailure(e.message);
    }
  }

  @override
  Future<void> saveSettings(AppSettingsEntity settings) async {
    try {
      await _localDataSource.saveSettings(settings);
    } on AppException catch (e) {
      throw CacheFailure(e.message);
    }
  }

  @override
  Future<void> updateSetting(String key, dynamic value) async {
    try {
      switch (key) {
        case 'isDarkMode':
          await _localDataSource.setDarkMode(value as bool);
        case 'language':
          await _localDataSource.setLanguage(value as String);
        case 'enableNotifications':
          await _localDataSource.setNotifications(value as bool);
        case 'enableCallerId':
          await _localDataSource.setCallerId(value as bool);
        case 'autoSyncContacts':
          await _localDataSource.setAutoSync(value as bool);
        case 'anonymousMode':
          await _localDataSource.setAnonymousMode(value as bool);
        case 'region':
          await _localDataSource.setRegion(value as String?);
      }
    } on AppException catch (e) {
      throw CacheFailure(e.message);
    }
  }
}
