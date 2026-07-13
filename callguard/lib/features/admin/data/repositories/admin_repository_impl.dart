import 'package:callguard/core/shared/errors/failure.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/admin/domain/entities/admin_stats_entity.dart';
import 'package:callguard/features/admin/domain/entities/reported_number_entity.dart';
import 'package:callguard/features/admin/domain/entities/log_entry_entity.dart';
import 'package:callguard/features/admin/domain/repositories/admin_repository.dart';
import 'package:callguard/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:callguard/features/admin/data/models/admin_stats_model.dart';
import 'package:callguard/features/admin/data/models/reported_number_model.dart';
import 'package:callguard/features/profile/data/models/profile_model.dart';
import 'package:callguard/features/profile/domain/entities/profile_entity.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource _remoteDataSource;

  AdminRepositoryImpl(this._remoteDataSource);

  @override
  Future<AdminStatsEntity> getStats() async {
    try {
      final model = await _remoteDataSource.fetchStats();
      return model.toEntity();
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<List<ReportedNumberEntity>> getReportedNumbers({
    required int page,
    required int limit,
    String? sortBy,
    String? filter,
  }) async {
    try {
      final models = await _remoteDataSource.fetchReportedNumbers(
        page: page,
        limit: limit,
        sortBy: sortBy,
        filter: filter,
      );
      return models.map((m) => m.toEntity()).toList();
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<ProfileEntity?> getUserByUid(String uid) async {
    try {
      final model = await _remoteDataSource.fetchUserByUid(uid);
      return model?.toEntity();
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<void> blockNumber(String phoneNumber) async {
    try {
      await _remoteDataSource.blockNumber(phoneNumber);
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<void> unblockNumber(String phoneNumber) async {
    try {
      await _remoteDataSource.unblockNumber(phoneNumber);
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<void> verifyNumber(String phoneNumber) async {
    try {
      await _remoteDataSource.verifyNumber(phoneNumber);
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<void> deleteReport(String reportId) async {
    try {
      await _remoteDataSource.deleteReport(reportId);
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<void> banUser(String uid) async {
    try {
      await _remoteDataSource.banUser(uid);
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<List<LogEntryEntity>> getActivityLogs({
    required int page,
    required int limit,
  }) async {
    try {
      final logs = await _remoteDataSource.fetchActivityLogs(page: page, limit: limit);
      return logs.map((data) => LogEntryEntity(
        id: data['id'] as String,
        action: data['action'] as String? ?? '',
        adminUid: data['adminUid'] as String?,
        targetUid: data['targetUid'] as String?,
        details: data['details'] as String?,
        createdAt: (data['createdAt'] as dynamic)?.toDate() ?? DateTime.now(),
      )).toList();
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  Failure _mapFailure(AppException e) {
    return switch (e) {
      ServerException s => ServerFailure(s.message, statusCode: int.tryParse(s.code ?? '')),
      AuthException a => AuthFailure(a.message, code: a.code),
      PermissionException p => PermissionFailure(p.message),
      _ => ServerFailure(e.message),
    };
  }
}
