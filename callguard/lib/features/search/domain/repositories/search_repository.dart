import 'package:callguard/features/search/domain/entities/search_result_entity.dart';

abstract class SearchRepository {
  Future<SearchResultEntity?> searchByPhone(String phoneNumber);

  Future<List<String>> searchHistory();

  Future<void> clearHistory();

  Future<void> reportNumber(String phoneNumber, String category, String? note);
}
