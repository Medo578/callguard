import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/search/domain/entities/spam_info_entity.dart';

part 'spam_info_model.freezed.dart';
part 'spam_info_model.g.dart';

@freezed
class SpamInfoModel with _$SpamInfoModel {
  const factory SpamInfoModel({
    @Default(false) bool isSpam,
    @Default(0) int spamScore,
    @Default(0) int reportCount,
    String? spamCategory,
    @Default(0) int confidenceScore,
  }) = _SpamInfoModel;

  factory SpamInfoModel.fromJson(Map<String, dynamic> json) =>
      _$SpamInfoModelFromJson(json);

  factory SpamInfoModel.fromEntity(SpamInfoEntity entity) {
    return SpamInfoModel(
      isSpam: entity.isSpam,
      spamScore: entity.spamScore,
      reportCount: entity.reportCount,
      spamCategory: entity.spamCategory,
      confidenceScore: entity.confidenceScore,
    );
  }
}

extension SpamInfoModelExtensions on SpamInfoModel {
  SpamInfoEntity toEntity() {
    return SpamInfoEntity(
      isSpam: isSpam,
      spamScore: spamScore,
      reportCount: reportCount,
      spamCategory: spamCategory,
      confidenceScore: confidenceScore,
    );
  }
}
