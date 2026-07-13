import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/spam/domain/entities/report_entity.dart';

part 'report_model.freezed.dart';
part 'report_model.g.dart';

@freezed
class ReportModel with _$ReportModel {
  const factory ReportModel({
    required String id,
    required String phoneNumber,
    required String category,
    String? description,
    required String reporterId,
    required DateTime createdAt,
  }) = _ReportModel;

  factory ReportModel.fromJson(Map<String, dynamic> json) =>
      _$ReportModelFromJson(json);

  factory ReportModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReportModel.fromJson({
      ...data,
      'id': doc.id,
    });
  }

}

extension ReportModelX on ReportModel {
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    if (json['createdAt'] is DateTime) {
      json['createdAt'] = Timestamp.fromDate(json['createdAt'] as DateTime);
    }
    return json;
  }
  ReportEntity toEntity() {
    return ReportEntity(
      id: id,
      phoneNumber: phoneNumber,
      category: category,
      description: description,
      reporterId: reporterId,
      createdAt: createdAt,
    );
  }
}
