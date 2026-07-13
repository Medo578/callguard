// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reported_number_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReportedNumberModelImpl _$$ReportedNumberModelImplFromJson(
  Map<String, dynamic> json,
) => _$ReportedNumberModelImpl(
  phoneNumber: json['phoneNumber'] as String,
  displayName: json['displayName'] as String,
  spamScore: (json['spamScore'] as num?)?.toInt() ?? 0,
  confidenceScore: (json['confidenceScore'] as num?)?.toInt() ?? 0,
  reportsCount: (json['reportsCount'] as num?)?.toInt() ?? 0,
  isVerified: json['isVerified'] as bool? ?? false,
  isBlocked: json['isBlocked'] as bool? ?? false,
  lastReportedAt: DateTime.parse(json['lastReportedAt'] as String),
);

Map<String, dynamic> _$$ReportedNumberModelImplToJson(
  _$ReportedNumberModelImpl instance,
) => <String, dynamic>{
  'phoneNumber': instance.phoneNumber,
  'displayName': instance.displayName,
  'spamScore': instance.spamScore,
  'confidenceScore': instance.confidenceScore,
  'reportsCount': instance.reportsCount,
  'isVerified': instance.isVerified,
  'isBlocked': instance.isBlocked,
  'lastReportedAt': instance.lastReportedAt.toIso8601String(),
};
