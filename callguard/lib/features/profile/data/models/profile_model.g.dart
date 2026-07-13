// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileModelImpl _$$ProfileModelImplFromJson(Map<String, dynamic> json) =>
    _$ProfileModelImpl(
      uid: json['uid'] as String,
      displayName: json['displayName'] as String,
      photoUrl: json['photoUrl'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      email: json['email'] as String?,
      totalReports: (json['totalReports'] as num?)?.toInt() ?? 0,
      totalSearches: (json['totalSearches'] as num?)?.toInt() ?? 0,
      memberSince: DateTime.parse(json['memberSince'] as String),
      isVerified: json['isVerified'] as bool? ?? false,
    );

Map<String, dynamic> _$$ProfileModelImplToJson(_$ProfileModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'displayName': instance.displayName,
      'photoUrl': instance.photoUrl,
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'totalReports': instance.totalReports,
      'totalSearches': instance.totalSearches,
      'memberSince': instance.memberSince.toIso8601String(),
      'isVerified': instance.isVerified,
    };
