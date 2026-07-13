import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:callguard/features/profile/domain/entities/profile_entity.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
class ProfileModel with _$ProfileModel {
  const factory ProfileModel({
    required String uid,
    required String displayName,
    String? photoUrl,
    String? phoneNumber,
    String? email,
    @Default(0) int totalReports,
    @Default(0) int totalSearches,
    required DateTime memberSince,
    @Default(false) bool isVerified,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  factory ProfileModel.fromFirestore(Map<String, dynamic> data, String uid) {
    return ProfileModel(
      uid: uid,
      displayName: data['displayName'] as String? ?? '',
      photoUrl: data['photoUrl'] as String?,
      phoneNumber: data['phoneNumber'] as String?,
      email: data['email'] as String?,
      totalReports: data['totalReports'] as int? ?? 0,
      totalSearches: data['totalSearches'] as int? ?? 0,
      memberSince: (data['memberSince'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isVerified: data['isVerified'] as bool? ?? false,
    );
  }
}

extension ProfileModelX on ProfileModel {
  Map<String, dynamic> toFirestore() {
    return {
      'displayName': displayName,
      'photoUrl': photoUrl,
      'phoneNumber': phoneNumber,
      'email': email,
      'totalReports': totalReports,
      'totalSearches': totalSearches,
      'memberSince': memberSince,
      'isVerified': isVerified,
    };
  }

  ProfileEntity toEntity() {
    return ProfileEntity(
      uid: uid,
      displayName: displayName,
      photoUrl: photoUrl,
      phoneNumber: phoneNumber,
      email: email,
      totalReports: totalReports,
      totalSearches: totalSearches,
      memberSince: memberSince,
      isVerified: isVerified,
    );
  }
}
