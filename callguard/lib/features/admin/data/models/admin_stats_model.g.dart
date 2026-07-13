// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminStatsModelImpl _$$AdminStatsModelImplFromJson(
  Map<String, dynamic> json,
) => _$AdminStatsModelImpl(
  totalUsers: (json['totalUsers'] as num?)?.toInt() ?? 0,
  totalReports: (json['totalReports'] as num?)?.toInt() ?? 0,
  totalSpamNumbers: (json['totalSpamNumbers'] as num?)?.toInt() ?? 0,
  totalBusinessProfiles: (json['totalBusinessProfiles'] as num?)?.toInt() ?? 0,
  reportsToday: (json['reportsToday'] as num?)?.toInt() ?? 0,
  activeUsersToday: (json['activeUsersToday'] as num?)?.toInt() ?? 0,
  lastUpdated: DateTime.parse(json['lastUpdated'] as String),
);

Map<String, dynamic> _$$AdminStatsModelImplToJson(
  _$AdminStatsModelImpl instance,
) => <String, dynamic>{
  'totalUsers': instance.totalUsers,
  'totalReports': instance.totalReports,
  'totalSpamNumbers': instance.totalSpamNumbers,
  'totalBusinessProfiles': instance.totalBusinessProfiles,
  'reportsToday': instance.reportsToday,
  'activeUsersToday': instance.activeUsersToday,
  'lastUpdated': instance.lastUpdated.toIso8601String(),
};
