import 'package:callguard/features/search/domain/entities/spam_info_entity.dart';

class SearchResultEntity {
  final String phoneNumber;
  final String? displayName;
  final String? photoUrl;
  final SpamInfoEntity? spamInfo;
  final String? businessName;
  final String? businessCategory;
  final bool isVerified;
  final DateTime lastUpdated;

  const SearchResultEntity({
    required this.phoneNumber,
    this.displayName,
    this.photoUrl,
    this.spamInfo,
    this.businessName,
    this.businessCategory,
    this.isVerified = false,
    required this.lastUpdated,
  });

  Map<String, dynamic> toMap() {
    return {
      'phoneNumber': phoneNumber,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'spamInfo': spamInfo?.toMap(),
      'businessName': businessName,
      'businessCategory': businessCategory,
      'isVerified': isVerified,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory SearchResultEntity.fromMap(Map<String, dynamic> map) {
    return SearchResultEntity(
      phoneNumber: map['phoneNumber'] as String,
      displayName: map['displayName'] as String?,
      photoUrl: map['photoUrl'] as String?,
      spamInfo: map['spamInfo'] != null
          ? SpamInfoEntity.fromMap(map['spamInfo'] as Map<String, dynamic>)
          : null,
      businessName: map['businessName'] as String?,
      businessCategory: map['businessCategory'] as String?,
      isVerified: map['isVerified'] as bool? ?? false,
      lastUpdated: DateTime.parse(map['lastUpdated'] as String),
    );
  }
}
