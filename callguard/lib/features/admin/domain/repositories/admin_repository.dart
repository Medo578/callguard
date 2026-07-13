import 'package:callguard/features/admin/domain/entities/admin_stats_entity.dart';
import 'package:callguard/features/admin/domain/entities/reported_number_entity.dart';
import 'package:callguard/features/admin/domain/entities/log_entry_entity.dart';
import 'package:callguard/features/profile/domain/entities/profile_entity.dart';

abstract class AdminRepository {
  Future<AdminStatsEntity> getStats();
  Future<List<ReportedNumberEntity>> getReportedNumbers({
    required int page,
    required int limit,
    String? sortBy,
    String? filter,
  });
  Future<ProfileEntity?> getUserByUid(String uid);
  Future<void> blockNumber(String phoneNumber);
  Future<void> unblockNumber(String phoneNumber);
  Future<void> verifyNumber(String phoneNumber);
  Future<void> deleteReport(String reportId);
  Future<void> banUser(String uid);
  Future<List<LogEntryEntity>> getActivityLogs({
    required int page,
    required int limit,
  });
}
