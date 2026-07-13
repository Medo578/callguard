import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/spam/domain/entities/reputation_entity.dart';

part 'reputation_model.freezed.dart';
part 'reputation_model.g.dart';

@freezed
class ReputationModel with _$ReputationModel {
  const factory ReputationModel({
    required String phoneNumber,
    String? displayName,
    @Default(0) int confidenceScore,
    @Default(0) int spamScore,
    @Default(0) int reportsCount,
    @Default('unverified') String verificationLevel,
    required DateTime lastUpdated,
  }) = _ReputationModel;

  factory ReputationModel.fromJson(Map<String, dynamic> json) =>
      _$ReputationModelFromJson(json);

  factory ReputationModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReputationModel.fromJson(data);
  }

}

extension ReputationModelX on ReputationModel {
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('phoneNumber');
    return json;
  }
  ReputationEntity toEntity() {
    return ReputationEntity(
      phoneNumber: phoneNumber,
      displayName: displayName,
      confidenceScore: confidenceScore,
      spamScore: spamScore,
      reportsCount: reportsCount,
      verificationLevel: verificationLevel,
      lastUpdated: lastUpdated,
    );
  }
}
