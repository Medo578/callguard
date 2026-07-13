import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/network_info.dart';
import 'package:callguard/core/shared/utils/phone_validator.dart';
import 'package:callguard/features/spam/data/datasources/spam_local_datasource.dart';
import 'package:callguard/features/spam/data/datasources/spam_remote_datasource.dart';
import 'package:callguard/features/spam/data/models/report_model.dart';
import 'package:callguard/features/spam/data/models/reputation_model.dart';
import 'package:callguard/features/spam/domain/entities/report_entity.dart';
import 'package:callguard/features/spam/domain/entities/reputation_entity.dart';
import 'package:callguard/features/spam/domain/repositories/spam_repository.dart';

class SpamRepositoryImpl implements SpamRepository {
  final SpamRemoteDataSource _remoteDataSource;
  final SpamLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  SpamRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
  );

  @override
  Future<void> reportNumber(
    String phoneNumber,
    String category,
    String? description,
  ) async {
    _validatePhoneNumber(phoneNumber);
    _validateCategory(category);

    if (!await _networkInfo.isConnected) {
      await _localDataSource.addPendingReport({
        'phoneNumber': phoneNumber,
        'category': category,
        'description': description ?? '',
        'createdAt': DateTime.now().toIso8601String(),
      });
      return;
    }

    final reporterId = const Uuid().v4();

    try {
      await _remoteDataSource.submitReport(
        phoneNumber: phoneNumber,
        category: category,
        description: description,
        reporterId: reporterId,
      );
    } on ServerException {
      await _localDataSource.addPendingReport({
        'phoneNumber': phoneNumber,
        'category': category,
        'description': description ?? '',
        'createdAt': DateTime.now().toIso8601String(),
      });
      rethrow;
    }

    await _syncPendingReports();
  }

  @override
  Future<ReputationEntity?> getReputation(String phoneNumber) async {
    _validatePhoneNumber(phoneNumber);

    final cached = _localDataSource.getCachedReputation(phoneNumber);
    if (cached != null) {
      return cached.toEntity();
    }

    if (!await _networkInfo.isConnected) return null;

    try {
      final remote = await _remoteDataSource.getReputation(phoneNumber);
      if (remote != null) {
        await _localDataSource.cacheReputation(remote);
        return remote.toEntity();
      }
      return null;
    } on ServerException {
      if (cached != null) return cached.toEntity();
      rethrow;
    }
  }

  @override
  Future<List<ReportEntity>> getReportsForNumber(String phoneNumber) async {
    _validatePhoneNumber(phoneNumber);

    if (!await _networkInfo.isConnected) {
      throw NetworkException('No internet connection');
    }

    final remote = await _remoteDataSource.getReportsForNumber(phoneNumber);
    return remote.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<ReputationEntity>> getTopSpamNumbers(int limit) async {
    if (!await _networkInfo.isConnected) {
      throw NetworkException('No internet connection');
    }

    final remote = await _remoteDataSource.getTopSpamNumbers(limit);
    return remote.map((model) => model.toEntity()).toList();
  }

  @override
  List<String> getSpamCategories() {
    return [
      'spam',
      'scam',
      'telemarketing',
      'fraud',
      'business',
      'personal',
    ];
  }

  Future<void> _syncPendingReports() async {
    if (!await _networkInfo.isConnected) return;

    final pending = _localDataSource.getPendingReports();
    if (pending.isEmpty) return;

    for (final report in pending) {
      try {
        await _remoteDataSource.submitReport(
          phoneNumber: report['phoneNumber'] as String,
          category: report['category'] as String,
          description: report['description'] as String?,
          reporterId: const Uuid().v4(),
        );
      } on ServerException {
        return;
      }
    }

    await _localDataSource.clearPendingReports();
  }

  void _validatePhoneNumber(String phoneNumber) {
    if (!PhoneValidator.isValid(phoneNumber)) {
      throw ValidationException('Invalid phone number format');
    }
  }

  void _validateCategory(String category) {
    final validCategories = getSpamCategories();
    if (!validCategories.contains(category)) {
      throw ValidationException(
        'Invalid category. Must be one of: ${validCategories.join(", ")}',
      );
    }
  }
}

final spamRepositoryProvider = Provider<SpamRepository>((ref) {
  return SpamRepositoryImpl(
    ref.watch(spamRemoteDataSourceProvider),
    ref.watch(spamLocalDataSourceProvider),
    ref.watch(networkInfoProvider),
  );
});
