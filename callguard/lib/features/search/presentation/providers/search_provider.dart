import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/search/data/repositories/search_repository_impl.dart';
import 'package:callguard/features/search/domain/entities/search_result_entity.dart';
import 'package:callguard/features/search/domain/entities/spam_info_entity.dart';
import 'package:callguard/features/search/domain/repositories/search_repository.dart';

enum SearchStateStatus {
  initial,
  loading,
  loaded,
  notFound,
  error,
  rateLimited,
}

class SearchState {
  final SearchStateStatus status;
  final SearchResultEntity? result;
  final List<String> recentSearches;
  final String? errorMessage;
  final String currentQuery;

  const SearchState({
    this.status = SearchStateStatus.initial,
    this.result,
    this.recentSearches = const [],
    this.errorMessage,
    this.currentQuery = '',
  });

  SearchState copyWith({
    SearchStateStatus? status,
    SearchResultEntity? result,
    List<String>? recentSearches,
    String? errorMessage,
    String? currentQuery,
    bool clearResult = false,
  }) {
    return SearchState(
      status: status ?? this.status,
      result: clearResult ? null : (result ?? this.result),
      recentSearches: recentSearches ?? this.recentSearches,
      errorMessage: clearResult ? null : (errorMessage ?? this.errorMessage),
      currentQuery: currentQuery ?? this.currentQuery,
    );
  }
}

class SearchNotifier extends StateNotifier<SearchState> {
  final SearchRepository _repository;

  SearchNotifier(this._repository) : super(const SearchState());

  Future<void> search(String phone) async {
    if (phone.isEmpty) {
      state = state.copyWith(
        status: SearchStateStatus.initial,
        clearResult: true,
      );
      return;
    }

    state = state.copyWith(
      status: SearchStateStatus.loading,
      currentQuery: phone,
      clearResult: true,
    );

    try {
      final result = await _repository.searchByPhone(phone);
      if (result != null) {
        state = state.copyWith(
          status: SearchStateStatus.loaded,
          result: result,
        );
      } else {
        state = state.copyWith(
          status: SearchStateStatus.notFound,
          result: SearchResultEntity(
            phoneNumber: phone,
            lastUpdated: DateTime.now(),
          ),
        );
      }
    } on RateLimitException {
      state = state.copyWith(
        status: SearchStateStatus.rateLimited,
        errorMessage: 'Too many searches. Please wait a moment.',
      );
    } on ValidationException catch (e) {
      state = state.copyWith(
        status: SearchStateStatus.error,
        errorMessage: e.message,
      );
    } on NetworkException catch (e) {
      state = state.copyWith(
        status: SearchStateStatus.error,
        errorMessage: e.message,
      );
    } on AppException catch (e) {
      state = state.copyWith(
        status: SearchStateStatus.error,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        status: SearchStateStatus.error,
        errorMessage: 'Search failed. Please try again.',
      );
    }
  }

  void clear() {
    state = const SearchState();
  }

  Future<void> loadHistory() async {
    final history = await _repository.searchHistory();
    state = state.copyWith(
      recentSearches: history,
      status: state.status == SearchStateStatus.initial
          ? SearchStateStatus.initial
          : state.status,
    );
  }

  Future<void> clearHistory() async {
    await _repository.clearHistory();
    state = state.copyWith(recentSearches: const []);
  }

  Future<void> reportNumber(String phoneNumber, String category, {String? note}) async {
    try {
      await _repository.reportNumber(phoneNumber, category, note);
    } on AppException catch (e) {
      state = state.copyWith(
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        errorMessage: 'Failed to submit report',
      );
    }
  }
}

final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  final repository = ref.watch(searchRepositoryProvider);
  return SearchNotifier(repository);
});
