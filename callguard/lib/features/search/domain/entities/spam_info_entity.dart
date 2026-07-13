class SpamInfoEntity {
  final bool isSpam;
  final int spamScore;
  final int reportCount;
  final String? spamCategory;
  final int confidenceScore;

  const SpamInfoEntity({
    required this.isSpam,
    required this.spamScore,
    required this.reportCount,
    this.spamCategory,
    required this.confidenceScore,
  });

  Map<String, dynamic> toMap() {
    return {
      'isSpam': isSpam,
      'spamScore': spamScore,
      'reportCount': reportCount,
      'spamCategory': spamCategory,
      'confidenceScore': confidenceScore,
    };
  }

  factory SpamInfoEntity.fromMap(Map<String, dynamic> map) {
    return SpamInfoEntity(
      isSpam: map['isSpam'] as bool? ?? false,
      spamScore: map['spamScore'] as int? ?? 0,
      reportCount: map['reportCount'] as int? ?? 0,
      spamCategory: map['spamCategory'] as String?,
      confidenceScore: map['confidenceScore'] as int? ?? 0,
    );
  }
}
