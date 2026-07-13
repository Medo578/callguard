// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reputation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReputationModelImpl _$$ReputationModelImplFromJson(
  Map<String, dynamic> json,
) => _$ReputationModelImpl(
  phoneNumber: json['phoneNumber'] as String,
  displayName: json['displayName'] as String?,
  confidenceScore: (json['confidenceScore'] as num?)?.toInt() ?? 0,
  spamScore: (json['spamScore'] as num?)?.toInt() ?? 0,
  reportsCount: (json['reportsCount'] as num?)?.toInt() ?? 0,
  verificationLevel: json['verificationLevel'] as String? ?? 'unverified',
  lastUpdated: DateTime.parse(json['lastUpdated'] as String),
);

Map<String, dynamic> _$$ReputationModelImplToJson(
  _$ReputationModelImpl instance,
) => <String, dynamic>{
  'phoneNumber': instance.phoneNumber,
  'displayName': instance.displayName,
  'confidenceScore': instance.confidenceScore,
  'spamScore': instance.spamScore,
  'reportsCount': instance.reportsCount,
  'verificationLevel': instance.verificationLevel,
  'lastUpdated': instance.lastUpdated.toIso8601String(),
};
