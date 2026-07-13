class ReputationEntity {
  final String phoneNumber;
  final String? displayName;
  final int confidenceScore;
  final int spamScore;
  final int reportsCount;
  final String verificationLevel;
  final DateTime lastUpdated;

  const ReputationEntity({
    required this.phoneNumber,
    this.displayName,
    this.confidenceScore = 0,
    this.spamScore = 0,
    this.reportsCount = 0,
    this.verificationLevel = 'unverified',
    required this.lastUpdated,
  });
}
