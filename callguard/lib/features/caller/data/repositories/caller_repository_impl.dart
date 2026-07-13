import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/network_info.dart';
import 'package:callguard/features/caller/data/datasources/caller_local_datasource.dart';
import 'package:callguard/features/caller/data/datasources/caller_remote_datasource.dart';
import 'package:callguard/features/caller/data/models/caller_info_model.dart';
import 'package:callguard/features/caller/domain/entities/caller_info_entity.dart';
import 'package:callguard/features/caller/domain/repositories/caller_repository.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CallerRepositoryImpl implements CallerRepository {
  final CallerRemoteDataSource _remoteDataSource;
  final CallerLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  CallerRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
  );

  @override
  Future<CallerInfoEntity?> getCallerInfo(String phoneNumber) async {
    final cached = _localDataSource.getCachedCallerInfo(phoneNumber);
    if (cached != null) {
      return cached.toEntity();
    }

    if (!await _networkInfo.isConnected) {
      return null;
    }

    try {
      final remote = await _remoteDataSource.getCallerInfo(phoneNumber);
      if (remote != null) {
        await _localDataSource.cacheCallerInfo(remote);
        return remote.toEntity();
      }
      return null;
    } on ServerException {
      if (cached != null) return cached.toEntity();
      rethrow;
    }
  }

  @override
  Future<void> reportCaller(
      String phoneNumber, String category, String? note) async {
    if (!await _networkInfo.isConnected) {
      throw NetworkException('No internet connection');
    }

    await _remoteDataSource.addReport(
      phoneNumber: phoneNumber,
      category: category,
      note: note,
    );
  }

  @override
  Future<void> addToBlockList(String phoneNumber) async {
    await _localDataSource.addToBlockList(phoneNumber);

    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.addToBlockList(phoneNumber);
      } on ServerException {
        await _localDataSource.removeFromBlockList(phoneNumber);
        rethrow;
      }
    }
  }

  @override
  Future<bool> isBlocked(String phoneNumber) async {
    final local = await _localDataSource.isBlocked(phoneNumber);
    if (local) return true;

    if (!await _networkInfo.isConnected) return false;

    try {
      return await _remoteDataSource.isBlocked(phoneNumber);
    } on ServerException {
      return false;
    }
  }

  @override
  Future<List<String>> getBlockedList() async {
    final local = await _localDataSource.getBlockedList();

    if (!await _networkInfo.isConnected) return local;

    try {
      final remote = await _remoteDataSource.getBlockedList();
      final merged = {...local, ...remote};
      return merged.toList();
    } on ServerException {
      return local;
    }
  }

  static int _calculateSpamScore(
      CallerInfoModel info, List<dynamic> similarReports) {
    double score = info.spamScore.toDouble();

    if (similarReports.isNotEmpty) {
      final reportCount = similarReports.length;
      score += (reportCount * 5).clamp(0, 40);
    }

    return score.round().clamp(
          AppConstants.minSpamScore,
          AppConstants.maxSpamScore,
        );
  }

  static int _calculateConfidenceScore(CallerInfoModel info) {
    double score = info.confidenceScore.toDouble();

    if (info.isVerified) score += 20;
    if (info.businessName != null) score += 10;

    return score.round().clamp(
          AppConstants.minConfidenceScore,
          AppConstants.maxConfidenceScore,
        );
  }

  static bool _determineVerificationLevel(CallerInfoModel info) {
    return info.isVerified ||
        info.reportsCount >= 10 ||
        info.confidenceScore >= 70;
  }
}

final callerRepositoryProvider = Provider<CallerRepository>((ref) {
  return CallerRepositoryImpl(
    ref.watch(callerRemoteDataSourceProvider),
    ref.watch(callerLocalDataSourceProvider),
    ref.watch(networkInfoProvider),
  );
});
