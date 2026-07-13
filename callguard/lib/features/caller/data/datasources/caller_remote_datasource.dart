import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/supabase_service.dart';
import 'package:callguard/core/demo/demo_data.dart';
import 'package:callguard/features/caller/data/models/caller_info_model.dart';

class CallerRemoteDataSource {
  final SupabaseClient? _client;
  final bool _isDemo;
  final Map<String, DateTime> _rateLimitTracker = {};

  CallerRemoteDataSource({SupabaseClient? client})
      : _client = client,
        _isDemo = AppConstants.isDemo || client == null;

  Future<CallerInfoModel?> getCallerInfo(String phoneNumber) async {
    _checkRateLimit(phoneNumber);
    if (_isDemo) return DemoData.callerInfoFor(phoneNumber);

    try {
      final data = await _client!
          .from('phone_numbers')
          .select('*')
          .eq('phone_number', phoneNumber)
          .limit(1)
          .maybeSingle();

      if (data == null) return DemoData.callerInfoFor(phoneNumber);

      final camel = SupabaseService.snakeToCamel(data);
      return CallerInfoModel.fromJson(camel);
    } catch (_) {
      return DemoData.callerInfoFor(phoneNumber);
    }
  }

  Future<void> addReport({
    required String phoneNumber,
    required String category,
    String? note,
  }) async {
    if (_isDemo) return;
    try {
      await _client!.from('reports').insert({
        'phone_number': phoneNumber,
        'category': category,
        'note': note ?? '',
        'created_at': DateTime.now().toIso8601String(),
      });
      await _client!
          .from('phone_numbers')
          .update({'last_reported_at': DateTime.now().toIso8601String()})
          .eq('phone_number', phoneNumber);
    } catch (_) {}
  }

  Future<void> addToBlockList(String phoneNumber) async {
    if (_isDemo) return;
    try {
      await _client!.from('blocked_numbers').insert({
        'phone_number': phoneNumber,
        'blocked_at': DateTime.now().toIso8601String(),
      });
    } catch (_) {}
  }

  Future<bool> isBlocked(String phoneNumber) async {
    if (_isDemo) return false;
    try {
      final data = await _client!
          .from('blocked_numbers')
          .select('id')
          .eq('phone_number', phoneNumber)
          .limit(1)
          .maybeSingle();
      return data != null;
    } catch (_) {
      return false;
    }
  }

  Future<List<String>> getBlockedList() async {
    if (_isDemo) return [];
    try {
      final data = await _client!
          .from('blocked_numbers')
          .select('phone_number')
          .order('blocked_at', ascending: false);

      return data.map<String>((row) => row['phone_number'] as String).toList();
    } catch (_) {
      return [];
    }
  }

  void _checkRateLimit(String phoneNumber) {
    final now = DateTime.now();
    final lastLookup = _rateLimitTracker[phoneNumber];

    if (lastLookup != null &&
        now.difference(lastLookup).inSeconds <
            (60 / AppConstants.maxSearchesPerMinute)) {
      throw RateLimitException('Too many lookups. Please try again shortly.');
    }

    _rateLimitTracker[phoneNumber] = now;
  }
}

final callerRemoteDataSourceProvider = Provider<CallerRemoteDataSource>((ref) {
  try {
    return CallerRemoteDataSource(client: SupabaseService.client);
  } catch (_) {
    return CallerRemoteDataSource();
  }
});
