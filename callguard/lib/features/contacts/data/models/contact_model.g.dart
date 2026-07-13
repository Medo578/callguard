// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ContactModelImpl _$$ContactModelImplFromJson(Map<String, dynamic> json) =>
    _$ContactModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      normalizedPhoneNumber: json['normalizedPhoneNumber'] as String,
      photoUrl: json['photoUrl'] as String?,
      isSynced: json['isSynced'] as bool? ?? false,
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$ContactModelImplToJson(_$ContactModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'normalizedPhoneNumber': instance.normalizedPhoneNumber,
      'photoUrl': instance.photoUrl,
      'isSynced': instance.isSynced,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
    };
