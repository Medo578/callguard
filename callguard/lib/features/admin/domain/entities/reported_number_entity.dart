class ReportedNumberEntity {
  final String phoneNumber;
  final String displayName;
  final int spamScore;
  final int confidenceScore;
  final int reportsCount;
  final bool isVerified;
  final bool isBlocked;
  final DateTime lastReportedAt;

  const ReportedNumberEntity({
    required this.phoneNumber,
    required this.displayName,
    this.spamScore = 0,
    this.confidenceScore = 0,
    this.reportsCount = 0,
    this.isVerified = false,
    this.isBlocked = false,
    required this.lastReportedAt,
  });
}
