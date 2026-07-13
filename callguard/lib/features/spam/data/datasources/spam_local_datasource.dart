import 'dart:convert';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/di/providers.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/cache_service.dart';
import 'package:callguard/features/spam/data/models/reputation_model.dart';

class SpamLocalDataSource {
  final CacheService _cacheService;

  SpamLocalDataSource(this._cacheService);

  static const String _reputationPrefix = 'reputation_';
  static const String _pendingReportsKey = 'pending_reports';

  ReputationModel? getCachedReputation(String phoneNumber) {
    try {
      final data = _cacheService.get('$_reputationPrefix$phoneNumber');
      if (data == null) return null;
      return ReputationModel.fromJson(
        jsonDecode(data) as Map<String, dynamic>,
      );
    } catch (e) {
      throw CacheException('Failed to read cached reputation',
          originalError: e);
    }
  }

  Future<void> cacheReputation(ReputationModel reputation) async {
    try {
      await _cacheService.set(
        '$_reputationPrefix${reputation.phoneNumber}',
        jsonEncode(reputation.toJson()),
      );
    } catch (e) {
      throw CacheException('Failed to cache reputation',
          originalError: e);
    }
  }

  List<Map<String, dynamic>> getPendingReports() {
    try {
      final data = _cacheService.get(_pendingReportsKey);
      if (data == null) return [];
      final list = jsonDecode(data) as List<dynamic>;
      return list.cast<Map<String, dynamic>>();
    } catch (e) {
      throw CacheException('Failed to read pending reports',
          originalError: e);
    }
  }

  Future<void> addPendingReport(Map<String, dynamic> report) async {
    try {
      final pending = getPendingReports();
      pending.add(report);
      await _cacheService.set(
        _pendingReportsKey,
        jsonEncode(pending),
      );
    } catch (e) {
      throw CacheException('Failed to save pending report',
          originalError: e);
    }
  }

  Future<void> clearPendingReports() async {
    try {
      await _cacheService.delete(_pendingReportsKey);
    } catch (e) {
      throw CacheException('Failed to clear pending reports',
          originalError: e);
    }
  }
}

final spamLocalDataSourceProvider = Provider<SpamLocalDataSource>((ref) {
  return SpamLocalDataSource(ref.watch(cacheServiceProvider));
});
