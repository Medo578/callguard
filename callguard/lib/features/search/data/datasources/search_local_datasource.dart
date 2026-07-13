import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/di/providers.dart';
import 'package:callguard/features/search/data/models/search_result_model.dart';

final searchLocalDataSourceProvider = Provider<SearchLocalDataSource>((ref) {
  final box = ref.watch(hiveCacheProvider);
  return SearchLocalDataSource(box);
});

class SearchLocalDataSource {
  final Box _box;
  static const _historyKey = 'search_history';
  static const _resultsPrefix = 'search_result_';

  SearchLocalDataSource(this._box);

  List<String> searchHistory() {
    final data = _box.get(_historyKey);
    if (data == null) return [];
    final entry = jsonDecode(data as String) as Map<String, dynamic>;
    final list = entry['history'] as List<dynamic>;
    return list.cast<String>();
  }

  Future<void> addToHistory(String phoneNumber) async {
    final history = searchHistory();
    history.remove(phoneNumber);
    history.insert(0, phoneNumber);
    if (history.length > 20) {
      history.removeLast();
    }
    await _saveHistory(history);
  }

  Future<void> _saveHistory(List<String> history) async {
    final entry = jsonEncode({
      'history': history,
      'timestamp': DateTime.now().toIso8601String(),
    });
    await _box.put(_historyKey, entry);
  }

  Future<void> clearHistory() async {
    await _box.delete(_historyKey);
  }

  Future<void> cacheResult(SearchResultModel result) async {
    final key = '$_resultsPrefix${result.phoneNumber}';
    final entry = jsonEncode({
      'result': result.toJson(),
      'timestamp': DateTime.now().toIso8601String(),
    });
    await _box.put(key, entry);
  }

  SearchResultModel? getCachedResult(String phoneNumber) {
    final key = '$_resultsPrefix$phoneNumber';
    final data = _box.get(key);
    if (data == null) return null;

    final entry = jsonDecode(data as String) as Map<String, dynamic>;
    final timestamp = DateTime.parse(entry['timestamp'] as String);
    if (DateTime.now().difference(timestamp).inDays >
        AppConstants.cacheMaxAgeInDays) {
      _box.delete(key);
      return null;
    }

    return SearchResultModel.fromJson(
      entry['result'] as Map<String, dynamic>,
    );
  }

  Future<void> clearAllCachedResults() async {
    final keys = _box.keys
        .where((key) => key.toString().startsWith(_resultsPrefix))
        .toList();
    for (final key in keys) {
      await _box.delete(key);
    }
  }
}
