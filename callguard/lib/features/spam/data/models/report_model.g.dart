// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReportModelImpl _$$ReportModelImplFromJson(Map<String, dynamic> json) =>
    _$ReportModelImpl(
      id: json['id'] as String,
      phoneNumber: json['phoneNumber'] as String,
      category: json['category'] as String,
      description: json['description'] as String?,
      reporterId: json['reporterId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ReportModelImplToJson(_$ReportModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phoneNumber': instance.phoneNumber,
      'category': instance.category,
      'description': instance.description,
      'reporterId': instance.reporterId,
      'createdAt': instance.createdAt.toIso8601String(),
    };
