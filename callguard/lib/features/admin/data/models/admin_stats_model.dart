import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/admin/domain/entities/admin_stats_entity.dart';

part 'admin_stats_model.freezed.dart';
part 'admin_stats_model.g.dart';

@freezed
class AdminStatsModel with _$AdminStatsModel {
  const factory AdminStatsModel({
    @Default(0) int totalUsers,
    @Default(0) int totalReports,
    @Default(0) int totalSpamNumbers,
    @Default(0) int totalBusinessProfiles,
    @Default(0) int reportsToday,
    @Default(0) int activeUsersToday,
    required DateTime lastUpdated,
  }) = _AdminStatsModel;

  factory AdminStatsModel.fromJson(Map<String, dynamic> json) =>
      _$AdminStatsModelFromJson(json);

  factory AdminStatsModel.fromFirestore(Map<String, dynamic> data) {
    return AdminStatsModel(
      totalUsers: data['totalUsers'] as int? ?? 0,
      totalReports: data['totalReports'] as int? ?? 0,
      totalSpamNumbers: data['totalSpamNumbers'] as int? ?? 0,
      totalBusinessProfiles: data['totalBusinessProfiles'] as int? ?? 0,
      reportsToday: data['reportsToday'] as int? ?? 0,
      activeUsersToday: data['activeUsersToday'] as int? ?? 0,
      lastUpdated: (data['lastUpdated'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

extension AdminStatsModelX on AdminStatsModel {
  AdminStatsEntity toEntity() {
    return AdminStatsEntity(
      totalUsers: totalUsers,
      totalReports: totalReports,
      totalSpamNumbers: totalSpamNumbers,
      totalBusinessProfiles: totalBusinessProfiles,
      reportsToday: reportsToday,
      activeUsersToday: activeUsersToday,
      lastUpdated: lastUpdated,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'totalUsers': totalUsers,
      'totalReports': totalReports,
      'totalSpamNumbers': totalSpamNumbers,
      'totalBusinessProfiles': totalBusinessProfiles,
      'reportsToday': reportsToday,
      'activeUsersToday': activeUsersToday,
      'lastUpdated': lastUpdated,
    };
  }
}
