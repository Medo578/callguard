import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/search/domain/entities/search_result_entity.dart';
import 'package:callguard/features/search/data/models/spam_info_model.dart';

part 'search_result_model.freezed.dart';
part 'search_result_model.g.dart';

@freezed
class SearchResultModel with _$SearchResultModel {
  const factory SearchResultModel({
    required String phoneNumber,
    String? displayName,
    String? photoUrl,
    SpamInfoModel? spamInfo,
    String? businessName,
    String? businessCategory,
    @Default(false) bool isVerified,
    required DateTime lastUpdated,
  }) = _SearchResultModel;

  factory SearchResultModel.fromJson(Map<String, dynamic> json) =>
      _$SearchResultModelFromJson(json);

  factory SearchResultModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SearchResultModel.fromJson(data);
  }

  factory SearchResultModel.fromEntity(SearchResultEntity entity) {
    return SearchResultModel(
      phoneNumber: entity.phoneNumber,
      displayName: entity.displayName,
      photoUrl: entity.photoUrl,
      spamInfo: entity.spamInfo != null
          ? SpamInfoModel.fromEntity(entity.spamInfo!)
          : null,
      businessName: entity.businessName,
      businessCategory: entity.businessCategory,
      isVerified: entity.isVerified,
      lastUpdated: entity.lastUpdated,
    );
  }
}

extension SearchResultModelExtensions on SearchResultModel {
  Map<String, dynamic> toFirestore() {
    return toJson();
  }

  SearchResultEntity toEntity() {
    return SearchResultEntity(
      phoneNumber: phoneNumber,
      displayName: displayName,
      photoUrl: photoUrl,
      spamInfo: spamInfo?.toEntity(),
      businessName: businessName,
      businessCategory: businessCategory,
      isVerified: isVerified,
      lastUpdated: lastUpdated,
    );
  }
}
