import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:callguard/core/di/providers.dart';
import 'package:callguard/features/settings/domain/entities/app_settings_entity.dart';
import 'package:callguard/features/settings/domain/repositories/settings_repository.dart';
import 'package:callguard/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:callguard/features/settings/data/repositories/settings_repository_impl.dart';

class SettingsState {
  final AppSettingsEntity settings;

  const SettingsState({required this.settings});

  SettingsState copyWith({AppSettingsEntity? settings}) {
    return SettingsState(settings: settings ?? this.settings);
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  final SettingsRepository _repository;

  SettingsNotifier(this._repository)
      : super(SettingsState(settings: const AppSettingsEntity()));

  Future<void> loadSettings() async {
    final settings = await _repository.getSettings();
    state = SettingsState(settings: settings);
  }

  Future<void> toggleDarkMode() async {
    final updated = state.settings.copyWith(isDarkMode: !state.settings.isDarkMode);
    await _repository.saveSettings(updated);
    state = SettingsState(settings: updated);
  }

  Future<void> setLanguage(String language) async {
    final updated = state.settings.copyWith(language: language);
    await _repository.saveSettings(updated);
    state = SettingsState(settings: updated);
  }

  Future<void> toggleNotifications() async {
    final updated = state.settings.copyWith(enableNotifications: !state.settings.enableNotifications);
    await _repository.saveSettings(updated);
    state = SettingsState(settings: updated);
  }

  Future<void> toggleCallerId() async {
    final updated = state.settings.copyWith(enableCallerId: !state.settings.enableCallerId);
    await _repository.saveSettings(updated);
    state = SettingsState(settings: updated);
  }

  Future<void> toggleAutoSync() async {
    final updated = state.settings.copyWith(autoSyncContacts: !state.settings.autoSyncContacts);
    await _repository.saveSettings(updated);
    state = SettingsState(settings: updated);
  }

  Future<void> toggleAnonymousMode() async {
    final updated = state.settings.copyWith(anonymousMode: !state.settings.anonymousMode);
    await _repository.saveSettings(updated);
    state = SettingsState(settings: updated);
  }

  Future<void> setRegion(String? region) async {
    final updated = state.settings.copyWith(region: region);
    await _repository.saveSettings(updated);
    state = SettingsState(settings: updated);
  }
}

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final storage = ref.watch(secureStorageProvider);
  final dataSource = SettingsLocalDataSource(storage);
  return SettingsRepositoryImpl(dataSource);
});

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  return SettingsNotifier(repository);
});
