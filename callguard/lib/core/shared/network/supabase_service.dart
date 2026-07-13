import 'package:supabase_flutter/supabase_flutter.dart';
import 'supabase_config.dart';

class SupabaseService {
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;
    await Supabase.initialize(
      url: SupabaseConfig.supabaseUrl,
      publishableKey: SupabaseConfig.anonKey,
    );
    _initialized = true;
  }

  static SupabaseClient get client => Supabase.instance.client;

  static GoTrueClient get auth => client.auth;

  static SupabaseQueryBuilder get profiles =>
      client.from(SupabaseConfig.profilesTable);

  static SupabaseQueryBuilder get phoneNumbers =>
      client.from(SupabaseConfig.phoneNumbersTable);

  static SupabaseQueryBuilder get reports =>
      client.from(SupabaseConfig.reportsTable);

  static SupabaseQueryBuilder get contacts =>
      client.from(SupabaseConfig.contactsTable);

  static SupabaseQueryBuilder get blockedNumbers =>
      client.from(SupabaseConfig.blockedNumbersTable);

  static SupabaseQueryBuilder get searchHistory =>
      client.from(SupabaseConfig.searchHistoryTable);

  static Map<String, dynamic> snakeToCamel(Map<String, dynamic> map) {
    final result = <String, dynamic>{};
    map.forEach((key, value) {
      final camelKey = key.replaceAllMapped(
        RegExp(r'_(\w)'),
        (match) => match.group(1)!.toUpperCase(),
      );
      result[camelKey] = value;
    });
    return result;
  }
}
