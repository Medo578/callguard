import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/admin/domain/entities/reported_number_entity.dart';

part 'reported_number_model.freezed.dart';
part 'reported_number_model.g.dart';

@freezed
class ReportedNumberModel with _$ReportedNumberModel {
  const factory ReportedNumberModel({
    required String phoneNumber,
    required String displayName,
    @Default(0) int spamScore,
    @Default(0) int confidenceScore,
    @Default(0) int reportsCount,
    @Default(false) bool isVerified,
    @Default(false) bool isBlocked,
    required DateTime lastReportedAt,
  }) = _ReportedNumberModel;

  factory ReportedNumberModel.fromJson(Map<String, dynamic> json) =>
      _$ReportedNumberModelFromJson(json);

  factory ReportedNumberModel.fromFirestore(Map<String, dynamic> data, String phoneNumber) {
    return ReportedNumberModel(
      phoneNumber: phoneNumber,
      displayName: data['displayName'] as String? ?? phoneNumber,
      spamScore: data['spamScore'] as int? ?? 0,
      confidenceScore: data['confidenceScore'] as int? ?? 0,
      reportsCount: data['reportsCount'] as int? ?? 0,
      isVerified: data['isVerified'] as bool? ?? false,
      isBlocked: data['isBlocked'] as bool? ?? false,
      lastReportedAt: (data['lastReportedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

extension ReportedNumberModelX on ReportedNumberModel {
  ReportedNumberEntity toEntity() {
    return ReportedNumberEntity(
      phoneNumber: phoneNumber,
      displayName: displayName,
      spamScore: spamScore,
      confidenceScore: confidenceScore,
      reportsCount: reportsCount,
      isVerified: isVerified,
      isBlocked: isBlocked,
      lastReportedAt: lastReportedAt,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'phoneNumber': phoneNumber,
      'displayName': displayName,
      'spamScore': spamScore,
      'confidenceScore': confidenceScore,
      'reportsCount': reportsCount,
      'isVerified': isVerified,
      'isBlocked': isBlocked,
      'lastReportedAt': lastReportedAt,
    };
  }
}
