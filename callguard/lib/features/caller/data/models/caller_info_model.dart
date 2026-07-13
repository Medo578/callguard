import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/caller/domain/entities/caller_info_entity.dart';

part 'caller_info_model.freezed.dart';
part 'caller_info_model.g.dart';

@freezed
class CallerInfoModel with _$CallerInfoModel {
  const factory CallerInfoModel({
    required String phoneNumber,
    String? displayName,
    String? photoUrl,
    String? businessName,
    String? businessCategory,
    @Default(false) bool isSpam,
    @Default(0) int spamScore,
    @Default(0) int confidenceScore,
    @Default(false) bool isVerified,
    @Default(0) int reportsCount,
    required DateTime lastUpdated,
  }) = _CallerInfoModel;

  factory CallerInfoModel.fromJson(Map<String, dynamic> json) =>
      _$CallerInfoModelFromJson(json);

  factory CallerInfoModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CallerInfoModel.fromJson(data);
  }

}

extension CallerInfoModelX on CallerInfoModel {
  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('phoneNumber');
    return json;
  }
  CallerInfoEntity toEntity() {
    return CallerInfoEntity(
      phoneNumber: phoneNumber,
      displayName: displayName,
      photoUrl: photoUrl,
      businessName: businessName,
      businessCategory: businessCategory,
      isSpam: isSpam,
      spamScore: spamScore,
      confidenceScore: confidenceScore,
      isVerified: isVerified,
      reportsCount: reportsCount,
      lastUpdated: lastUpdated,
    );
  }
}
