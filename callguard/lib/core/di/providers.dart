import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../shared/network/api_client.dart';
import '../shared/constants/app_constants.dart';
import '../../features/settings/presentation/providers/settings_provider.dart';

final apiClientProvider = Provider<Dio>((ref) {
  return ApiClient.instance.dio;
});

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final hiveCacheProvider = Provider<Box>((ref) {
  return Hive.box(AppConstants.cacheBoxName);
});

final isDarkModeProvider = StateProvider<bool>((ref) => false);

final localeProvider = Provider<Locale>((ref) {
  final lang = ref.watch(settingsProvider.select((s) => s.settings.language));
  return Locale(lang);
});
