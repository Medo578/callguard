// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SearchResultModelImpl _$$SearchResultModelImplFromJson(
  Map<String, dynamic> json,
) => _$SearchResultModelImpl(
  phoneNumber: json['phoneNumber'] as String,
  displayName: json['displayName'] as String?,
  photoUrl: json['photoUrl'] as String?,
  spamInfo: json['spamInfo'] == null
      ? null
      : SpamInfoModel.fromJson(json['spamInfo'] as Map<String, dynamic>),
  businessName: json['businessName'] as String?,
  businessCategory: json['businessCategory'] as String?,
  isVerified: json['isVerified'] as bool? ?? false,
  lastUpdated: DateTime.parse(json['lastUpdated'] as String),
);

Map<String, dynamic> _$$SearchResultModelImplToJson(
  _$SearchResultModelImpl instance,
) => <String, dynamic>{
  'phoneNumber': instance.phoneNumber,
  'displayName': instance.displayName,
  'photoUrl': instance.photoUrl,
  'spamInfo': instance.spamInfo,
  'businessName': instance.businessName,
  'businessCategory': instance.businessCategory,
  'isVerified': instance.isVerified,
  'lastUpdated': instance.lastUpdated.toIso8601String(),
};
