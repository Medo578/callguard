import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../di/providers.dart';
import '../constants/app_constants.dart';

class CacheService {
  final Box _box;

  CacheService(this._box);

  String? get(String key) {
    final data = _box.get(key);
    if (data == null) return null;
    final entry = jsonDecode(data as String) as Map<String, dynamic>;
    final timestamp = DateTime.parse(entry['timestamp'] as String);
    if (DateTime.now().difference(timestamp).inDays > AppConstants.cacheMaxAgeInDays) {
      _box.delete(key);
      return null;
    }
    return entry['data'] as String?;
  }

  Future<void> set(String key, String data) async {
    final entry = jsonEncode({
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    });
    await _box.put(key, entry);
  }

  Future<void> delete(String key) async {
    await _box.delete(key);
  }

  Future<void> clear() async {
    await _box.clear();
  }

  bool has(String key) {
    return _box.containsKey(key);
  }
}

final cacheServiceProvider = Provider<CacheService>((ref) {
  final box = ref.watch(hiveCacheProvider);
  return CacheService(box);
});
