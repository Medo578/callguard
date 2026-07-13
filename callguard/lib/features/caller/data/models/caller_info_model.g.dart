// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'caller_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CallerInfoModelImpl _$$CallerInfoModelImplFromJson(
  Map<String, dynamic> json,
) => _$CallerInfoModelImpl(
  phoneNumber: json['phoneNumber'] as String,
  displayName: json['displayName'] as String?,
  photoUrl: json['photoUrl'] as String?,
  businessName: json['businessName'] as String?,
  businessCategory: json['businessCategory'] as String?,
  isSpam: json['isSpam'] as bool? ?? false,
  spamScore: (json['spamScore'] as num?)?.toInt() ?? 0,
  confidenceScore: (json['confidenceScore'] as num?)?.toInt() ?? 0,
  isVerified: json['isVerified'] as bool? ?? false,
  reportsCount: (json['reportsCount'] as num?)?.toInt() ?? 0,
  lastUpdated: DateTime.parse(json['lastUpdated'] as String),
);

Map<String, dynamic> _$$CallerInfoModelImplToJson(
  _$CallerInfoModelImpl instance,
) => <String, dynamic>{
  'phoneNumber': instance.phoneNumber,
  'displayName': instance.displayName,
  'photoUrl': instance.photoUrl,
  'businessName': instance.businessName,
  'businessCategory': instance.businessCategory,
  'isSpam': instance.isSpam,
  'spamScore': instance.spamScore,
  'confidenceScore': instance.confidenceScore,
  'isVerified': instance.isVerified,
  'reportsCount': instance.reportsCount,
  'lastUpdated': instance.lastUpdated.toIso8601String(),
};
