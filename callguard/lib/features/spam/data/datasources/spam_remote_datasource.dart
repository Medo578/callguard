import 'dart:collection';
import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/supabase_service.dart';
import 'package:callguard/features/spam/data/models/report_model.dart';
import 'package:callguard/features/spam/data/models/reputation_model.dart';
import 'package:callguard/features/spam/data/reputation/spam_score_calculator.dart';

class SpamRemoteDataSource {
  final SupabaseClient? _client;
  final bool _isDemo;
  final HashMap<String, int> _dailyReportCount = HashMap();

  SpamRemoteDataSource({SupabaseClient? client})
      : _client = client,
        _isDemo = AppConstants.isDemo || client == null;

  Future<void> submitReport({
    required String phoneNumber,
    required String category,
    String? description,
    required String reporterId,
  }) async {
    final client = _client;
    if (_isDemo || client == null) return;
    _validateRateLimit(reporterId);

    final existing = await client
        .from('reports')
        .select('id')
        .eq('phone_number', phoneNumber)
        .eq('reporter_id', reporterId)
        .limit(1)
        .maybeSingle();

    if (existing != null) {
      throw ConflictException('You have already reported this number');
    }

    await client.from('reports').insert({
      'phone_number': phoneNumber,
      'category': category,
      'description': description ?? '',
      'reporter_id': reporterId,
      'created_at': DateTime.now().toIso8601String(),
    });

    await client
        .from('phone_numbers')
        .upsert({
          'phone_number': phoneNumber,
          'last_reported_at': DateTime.now().toIso8601String(),
        });

    await _recomputeReputation(phoneNumber);
  }

  Future<ReputationModel?> getReputation(String phoneNumber) async {
    final client = _client;
    if (_isDemo || client == null) return null;
    try {
      final data = await client
          .from('phone_numbers')
          .select('*')
          .eq('phone_number', phoneNumber)
          .limit(1)
          .maybeSingle();

      if (data == null) return null;

      final camel = SupabaseService.snakeToCamel(data);
      return ReputationModel.fromJson(camel);
    } catch (e) {
      throw ServerException(
        'Failed to fetch reputation',
        originalError: e,
      );
    }
  }

  Future<List<ReportModel>> getReportsForNumber(String phoneNumber) async {
    final client = _client;
    if (_isDemo || client == null) throw ServerException('Not available in demo');
    try {
      final data = await client
          .from('reports')
          .select('*')
          .eq('phone_number', phoneNumber)
          .order('created_at', ascending: false);

      return data.map((row) {
        final camel = SupabaseService.snakeToCamel(row);
        return ReportModel.fromJson(camel);
      }).toList();
    } catch (e) {
      throw ServerException(
        'Failed to fetch reports',
        originalError: e,
      );
    }
  }

  Future<List<ReputationModel>> getTopSpamNumbers(int limit) async {
    final client = _client;
    if (_isDemo || client == null) throw ServerException('Not available in demo');
    try {
      final data = await client
          .from('phone_numbers')
          .select('*')
          .gt('spam_score', 0)
          .order('spam_score', ascending: false)
          .limit(limit);

      return data.map((row) {
        final camel = SupabaseService.snakeToCamel(row);
        return ReputationModel.fromJson(camel);
      }).toList();
    } catch (e) {
      throw ServerException(
        'Failed to fetch top spam numbers',
        originalError: e,
      );
    }
  }

  Future<List<ReputationModel>> getTopSpamNumbersPaginated(
    int limit,
    int? offset,
  ) async {
    final client = _client;
    if (_isDemo || client == null) throw ServerException('Not available in demo');
    try {
      final data = await client
          .from('phone_numbers')
          .select('*')
          .gt('spam_score', 0)
          .order('spam_score', ascending: false)
          .limit(limit)
          .range(offset ?? 0, (offset ?? 0) + limit - 1);

      return data.map((row) {
        final camel = SupabaseService.snakeToCamel(row);
        return ReputationModel.fromJson(camel);
      }).toList();
    } catch (e) {
      throw ServerException(
        'Failed to fetch paginated spam numbers',
        originalError: e,
      );
    }
  }

  Future<List<ReputationModel>> searchSpamNumbers(
    String query,
    int limit,
  ) async {
    final client = _client;
    if (_isDemo || client == null) throw ServerException('Not available in demo');
    try {
      final data = await client
          .from('phone_numbers')
          .select('*')
          .gt('spam_score', 0)
          .order('spam_score', ascending: false)
          .limit(limit);

      final results = data.map((row) {
        final camel = SupabaseService.snakeToCamel(row);
        return ReputationModel.fromJson(camel);
      }).where((model) =>
          model.phoneNumber.contains(query) ||
          (model.displayName?.toLowerCase() ?? '')
              .contains(query.toLowerCase()))
          .toList();

      return results;
    } catch (e) {
      throw ServerException(
        'Failed to search spam numbers',
        originalError: e,
      );
    }
  }

  Future<void> _recomputeReputation(String phoneNumber) async {
    final client = _client;
    if (_isDemo || client == null) return;
    try {
      final reportsData = await client
          .from('reports')
          .select('*')
          .eq('phone_number', phoneNumber);

      final reports = reportsData.map((row) {
        final camel = SupabaseService.snakeToCamel(row);
        return ReportModel.fromJson(camel).toEntity();
      }).toList();

      final uniqueReporters = reports
          .map((r) => r.reporterId)
          .toSet()
          .length;

      final firstReportDate = reports
          .map((r) => r.createdAt)
          .reduce((a, b) => a.isBefore(b) ? a : b);

      final spamScore =
          SpamScoreCalculator.calculateSpamScore(reports);
      final confidenceScore =
          SpamScoreCalculator.calculateConfidenceScore(
            reports.length,
            uniqueReporters,
            firstReportDate,
          );
      final verificationLevel =
          SpamScoreCalculator.determineVerificationLevel(
            reports.length,
            confidenceScore,
          );

      await client
          .from('phone_numbers')
          .update({
            'spam_score': spamScore,
            'confidence_score': confidenceScore,
            'reports_count': reports.length,
            'verification_level': verificationLevel,
            'last_updated': DateTime.now().toIso8601String(),
          })
          .eq('phone_number', phoneNumber);
    } catch (e) {
      throw ServerException(
        'Failed to recompute reputation',
        originalError: e,
      );
    }
  }

  void _validateRateLimit(String userId) {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final key = '$userId-$today';
    final count = _dailyReportCount[key] ?? 0;

    if (count >= AppConstants.maxReportsPerDay) {
      throw RateLimitException(
        'Daily report limit of ${AppConstants.maxReportsPerDay} reached',
      );
    }

    _dailyReportCount[key] = count + 1;
  }
}

final spamRemoteDataSourceProvider = Provider<SpamRemoteDataSource>((ref) {
  try {
    return SpamRemoteDataSource(client: SupabaseService.client);
  } catch (_) {
    return SpamRemoteDataSource();
  }
});
