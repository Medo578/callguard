// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spam_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SpamInfoModelImpl _$$SpamInfoModelImplFromJson(Map<String, dynamic> json) =>
    _$SpamInfoModelImpl(
      isSpam: json['isSpam'] as bool? ?? false,
      spamScore: (json['spamScore'] as num?)?.toInt() ?? 0,
      reportCount: (json['reportCount'] as num?)?.toInt() ?? 0,
      spamCategory: json['spamCategory'] as String?,
      confidenceScore: (json['confidenceScore'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SpamInfoModelImplToJson(_$SpamInfoModelImpl instance) =>
    <String, dynamic>{
      'isSpam': instance.isSpam,
      'spamScore': instance.spamScore,
      'reportCount': instance.reportCount,
      'spamCategory': instance.spamCategory,
      'confidenceScore': instance.confidenceScore,
    };
