import 'package:callguard/features/settings/domain/entities/app_settings_entity.dart';

abstract class SettingsRepository {
  Future<AppSettingsEntity> getSettings();
  Future<void> saveSettings(AppSettingsEntity settings);
  Future<void> updateSetting(String key, dynamic value);
}
