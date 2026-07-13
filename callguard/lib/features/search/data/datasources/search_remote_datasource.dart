import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/network/supabase_service.dart';
import 'package:callguard/features/search/data/models/search_result_model.dart';
import 'package:callguard/core/demo/demo_data.dart';

final searchRemoteDataSourceProvider = Provider<SearchRemoteDataSource>((ref) {
  try {
    return SearchRemoteDataSource(client: SupabaseService.client);
  } catch (_) {
    return SearchRemoteDataSource();
  }
});

class SearchRemoteDataSource {
  final SupabaseClient? _client;
  final bool _isDemo;

  SearchRemoteDataSource({SupabaseClient? client})
      : _client = client,
        _isDemo = AppConstants.isDemo || client == null;

  Future<SearchResultModel?> searchByPhone(String phoneNumber) async {
    if (_isDemo) return DemoData.searchResultFor(phoneNumber);
    try {
      final data = await _client!
          .from('phone_numbers')
          .select('*')
          .eq('phone_number', phoneNumber)
          .limit(1)
          .maybeSingle();

      if (data == null) return DemoData.searchResultFor(phoneNumber);

      final camel = SupabaseService.snakeToCamel(data);
      return SearchResultModel.fromJson(camel);
    } catch (_) {
      return DemoData.searchResultFor(phoneNumber);
    }
  }

  Future<void> reportNumber({
    required String phoneNumber,
    required String category,
    String? note,
    String? reporterId,
  }) async {
    if (_isDemo) return;
    try {
      await _client!.from('reports').insert({
        'phone_number': phoneNumber,
        'category': category,
        'note': note ?? '',
        'reporter_id': reporterId,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (_) {}
  }
}
