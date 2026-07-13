import 'package:flutter_test/flutter_test.dart';
import 'package:callguard/features/spam/data/reputation/spam_score_calculator.dart';
import 'package:callguard/features/spam/domain/entities/report_entity.dart';

ReportEntity _report({
  required String category,
  DateTime? createdAt,
}) {
  return ReportEntity(
    id: 'test_id',
    phoneNumber: '+12125551234',
    category: category,
    reporterId: 'reporter_1',
    createdAt: createdAt ?? DateTime.now(),
  );
}

void main() {
  group('SpamScoreCalculator.calculateSpamScore()', () {
    test('returns 0 for empty reports', () {
      expect(SpamScoreCalculator.calculateSpamScore([]), 0);
    });

    test('calculates score for single spam report', () {
      final reports = [_report(category: 'spam')];
      final score = SpamScoreCalculator.calculateSpamScore(reports);
      expect(score, greaterThan(0));
    });

    test('calculates higher score for fraud vs business', () {
      final fraud = SpamScoreCalculator.calculateSpamScore([
        _report(category: 'fraud'),
      ]);
      final business = SpamScoreCalculator.calculateSpamScore([
        _report(category: 'business'),
      ]);
      expect(fraud, greaterThan(business));
    });

    test('calculates higher score for scam vs telemarketing', () {
      final scam = SpamScoreCalculator.calculateSpamScore([
        _report(category: 'scam'),
      ]);
      final tele = SpamScoreCalculator.calculateSpamScore([
        _report(category: 'telemarketing'),
      ]);
      expect(scam, greaterThan(tele));
    });

    test('score does not exceed maxSpamScore', () {
      final manyReports = List.generate(100, (i) => _report(category: 'fraud'));
      final score = SpamScoreCalculator.calculateSpamScore(manyReports);
      expect(score, lessThanOrEqualTo(100));
    });

    test('score is not negative', () {
      final score = SpamScoreCalculator.calculateSpamScore([
        _report(category: 'personal'),
      ]);
      expect(score, greaterThanOrEqualTo(0));
    });

    test('handles mixed categories', () {
      final reports = [
        _report(category: 'spam'),
        _report(category: 'fraud'),
        _report(category: 'business'),
        _report(category: 'scam'),
      ];
      final score = SpamScoreCalculator.calculateSpamScore(reports);
      expect(score, greaterThan(0));
    });

    test('uses spam weight for unknown category', () {
      final score = SpamScoreCalculator.calculateSpamScore([
        _report(category: 'unknown_category'),
      ]);
      expect(score, greaterThan(0));
    });

    test('recency bonus is applied for recent reports', () {
      final recent = SpamScoreCalculator.calculateSpamScore([
        _report(category: 'spam', createdAt: DateTime.now()),
      ]);
      final old = SpamScoreCalculator.calculateSpamScore([
        _report(category: 'spam', createdAt: DateTime.now().subtract(const Duration(days: 100))),
      ]);
      expect(recent, greaterThanOrEqualTo(old));
    });
  });

  group('SpamScoreCalculator.calculateConfidenceScore()', () {
    test('returns 0 for zero total reports', () {
      expect(
        SpamScoreCalculator.calculateConfidenceScore(0, 0, DateTime.now()),
        0,
      );
    });

    test('returns higher score for more reports', () {
      final low = SpamScoreCalculator.calculateConfidenceScore(
        10,
        5,
        DateTime.now().subtract(const Duration(days: 30)),
      );
      final high = SpamScoreCalculator.calculateConfidenceScore(
        100,
        50,
        DateTime.now().subtract(const Duration(days: 30)),
      );
      expect(high, greaterThan(low));
    });

    test('returns higher score for longer time period', () {
      final recent = SpamScoreCalculator.calculateConfidenceScore(
        50,
        25,
        DateTime.now().subtract(const Duration(days: 10)),
      );
      final long = SpamScoreCalculator.calculateConfidenceScore(
        50,
        25,
        DateTime.now().subtract(const Duration(days: 365)),
      );
      expect(long, greaterThan(recent));
    });

    test('returns higher score for higher reporter ratio', () {
      final fewReporters = SpamScoreCalculator.calculateConfidenceScore(
        100,
        10,
        DateTime.now().subtract(const Duration(days: 60)),
      );
      final manyReporters = SpamScoreCalculator.calculateConfidenceScore(
        100,
        90,
        DateTime.now().subtract(const Duration(days: 60)),
      );
      expect(manyReporters, greaterThan(fewReporters));
    });

    test('clamps score to max 100', () {
      final score = SpamScoreCalculator.calculateConfidenceScore(
        1000,
        1000,
        DateTime.now().subtract(const Duration(days: 730)),
      );
      expect(score, lessThanOrEqualTo(100));
    });
  });

  group('SpamScoreCalculator.determineVerificationLevel()', () {
    test('returns unverified for zero reports', () {
      expect(SpamScoreCalculator.determineVerificationLevel(0, 0), 'unverified');
    });

    test('returns basic for <= 10 reports', () {
      expect(SpamScoreCalculator.determineVerificationLevel(5, 30), 'basic');
      expect(SpamScoreCalculator.determineVerificationLevel(10, 30), 'basic');
    });

    test('returns verified for <= 100 reports with low confidence', () {
      expect(
        SpamScoreCalculator.determineVerificationLevel(50, 50),
        'verified',
      );
    });

    test('returns trusted for > 100 reports with high confidence', () {
      expect(
        SpamScoreCalculator.determineVerificationLevel(150, 80),
        'trusted',
      );
    });

    test('returns verified for <= 100 reports regardless of high confidence', () {
      expect(
        SpamScoreCalculator.determineVerificationLevel(80, 90),
        'verified',
      );
    });

    test('returns verified for > 100 reports with low confidence', () {
      expect(
        SpamScoreCalculator.determineVerificationLevel(120, 50),
        'verified',
      );
    });
  });
}
