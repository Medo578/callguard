class ProfileEntity {
  final String uid;
  final String displayName;
  final String? photoUrl;
  final String? phoneNumber;
  final String? email;
  final int totalReports;
  final int totalSearches;
  final DateTime memberSince;
  final bool isVerified;

  const ProfileEntity({
    required this.uid,
    required this.displayName,
    this.photoUrl,
    this.phoneNumber,
    this.email,
    this.totalReports = 0,
    this.totalSearches = 0,
    required this.memberSince,
    this.isVerified = false,
  });

  ProfileEntity copyWith({
    String? uid,
    String? displayName,
    String? photoUrl,
    String? phoneNumber,
    String? email,
    int? totalReports,
    int? totalSearches,
    DateTime? memberSince,
    bool? isVerified,
  }) {
    return ProfileEntity(
      uid: uid ?? this.uid,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      totalReports: totalReports ?? this.totalReports,
      totalSearches: totalSearches ?? this.totalSearches,
      memberSince: memberSince ?? this.memberSince,
      isVerified: isVerified ?? this.isVerified,
    );
  }
}
