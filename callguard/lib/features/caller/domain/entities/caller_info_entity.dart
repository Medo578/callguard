class CallerInfoEntity {
  final String phoneNumber;
  final String? displayName;
  final String? photoUrl;
  final String? businessName;
  final String? businessCategory;
  final bool isSpam;
  final int spamScore;
  final int confidenceScore;
  final bool isVerified;
  final int reportsCount;
  final DateTime lastUpdated;

  const CallerInfoEntity({
    required this.phoneNumber,
    this.displayName,
    this.photoUrl,
    this.businessName,
    this.businessCategory,
    this.isSpam = false,
    this.spamScore = 0,
    this.confidenceScore = 0,
    this.isVerified = false,
    this.reportsCount = 0,
    required this.lastUpdated,
  });
}
