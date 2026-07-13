import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/features/spam/domain/entities/report_entity.dart';

class SpamScoreCalculator {
  static const double _spamWeight = 0.4;
  static const double _scamWeight = 0.5;
  static const double _telemarketingWeight = 0.2;
  static const double _fraudWeight = 0.6;
  static const double _businessWeight = 0.1;
  static const double _personalWeight = 0.05;

  static int calculateSpamScore(List<ReportEntity> reports) {
    if (reports.isEmpty) return 0;

    double weightedSum = 0;
    int totalWeight = 0;

    for (final report in reports) {
      double weight;
      switch (report.category) {
        case 'spam':
          weight = _spamWeight;
          break;
        case 'scam':
          weight = _scamWeight;
          break;
        case 'telemarketing':
          weight = _telemarketingWeight;
          break;
        case 'fraud':
          weight = _fraudWeight;
          break;
        case 'business':
          weight = _businessWeight;
          break;
        case 'personal':
          weight = _personalWeight;
          break;
        default:
          weight = _spamWeight;
      }

      weightedSum += weight * 100;
      totalWeight++;
    }

    if (totalWeight == 0) return 0;

    final baseScore = (weightedSum / totalWeight).round();
    final recencyBonus = _calculateRecencyBonus(reports);
    final finalScore = baseScore + recencyBonus;

    return finalScore.clamp(
      AppConstants.minSpamScore,
      AppConstants.maxSpamScore,
    );
  }

  static int calculateConfidenceScore(
    int totalReports,
    int uniqueReporters,
    DateTime firstReportDate,
  ) {
    if (totalReports == 0) return 0;

    double score = 0;

    score += (totalReports / 100 * 40).clamp(0, 40);

    final reporterRatio = uniqueReporters / totalReports;
    score += (reporterRatio * 30).clamp(0, 30);

    final daysSinceFirst = DateTime.now().difference(firstReportDate).inDays;
    score += (daysSinceFirst / 365 * 30).clamp(0, 30);

    return score.round().clamp(
          AppConstants.minConfidenceScore,
          AppConstants.maxConfidenceScore,
        );
  }

  static String determineVerificationLevel(
    int totalReports,
    int confidenceScore,
  ) {
    if (totalReports == 0) return 'unverified';
    if (totalReports <= 10) return 'basic';
    if (totalReports <= 100 && confidenceScore < 70) return 'verified';
    if (totalReports > 100 && confidenceScore >= 70) return 'trusted';
    if (totalReports <= 100) return 'verified';
    return 'trusted';
  }

  static int _calculateRecencyBonus(List<ReportEntity> reports) {
    final now = DateTime.now();
    int bonus = 0;

    for (final report in reports) {
      final daysAgo = now.difference(report.createdAt).inDays;
      if (daysAgo <= 7) {
        bonus += 5;
      } else if (daysAgo <= 30) {
        bonus += 3;
      } else if (daysAgo <= 90) {
        bonus += 1;
      }
    }

    return bonus;
  }
}
