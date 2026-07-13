import 'dart:convert';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:callguard/core/di/providers.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/cache_service.dart';
import 'package:callguard/features/caller/data/models/caller_info_model.dart';

class CallerLocalDataSource {
  final CacheService _cacheService;
  final FlutterSecureStorage _secureStorage;

  CallerLocalDataSource(this._cacheService, this._secureStorage);

  static const String _blockedPrefix = 'blocked_';

  CallerInfoModel? getCachedCallerInfo(String phoneNumber) {
    try {
      final data = _cacheService.get('caller_info_$phoneNumber');
      if (data == null) return null;
      return CallerInfoModel.fromJson(
        jsonDecode(data) as Map<String, dynamic>,
      );
    } catch (e) {
      throw CacheException('Failed to read cached caller info',
          originalError: e);
    }
  }

  Future<void> cacheCallerInfo(CallerInfoModel info) async {
    try {
      await _cacheService.set(
        'caller_info_${info.phoneNumber}',
        jsonEncode(info.toJson()),
      );
    } catch (e) {
      throw CacheException('Failed to cache caller info',
          originalError: e);
    }
  }

  Future<void> addToBlockList(String phoneNumber) async {
    try {
      await _secureStorage.write(
        key: '$_blockedPrefix$phoneNumber',
        value: 'true',
      );
    } catch (e) {
      throw StorageException('Failed to save blocked number',
          originalError: e);
    }
  }

  Future<bool> isBlocked(String phoneNumber) async {
    try {
      return await _secureStorage.containsKey(
        key: '$_blockedPrefix$phoneNumber',
      );
    } catch (e) {
      throw StorageException('Failed to check block status',
          originalError: e);
    }
  }

  Future<List<String>> getBlockedList() async {
    try {
      final all = await _secureStorage.readAll();
      return all.keys
          .where((key) => key.startsWith(_blockedPrefix))
          .map((key) => key.replaceFirst(_blockedPrefix, ''))
          .toList();
    } catch (e) {
      throw StorageException('Failed to get blocked list',
          originalError: e);
    }
  }

  Future<void> removeFromBlockList(String phoneNumber) async {
    try {
      await _secureStorage.delete(key: '$_blockedPrefix$phoneNumber');
    } catch (e) {
      throw StorageException('Failed to remove blocked number',
          originalError: e);
    }
  }
}

final callerLocalDataSourceProvider = Provider<CallerLocalDataSource>((ref) {
  return CallerLocalDataSource(
    ref.watch(cacheServiceProvider),
    ref.watch(secureStorageProvider),
  );
});
