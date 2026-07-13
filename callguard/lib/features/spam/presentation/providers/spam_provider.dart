import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/spam/domain/entities/report_entity.dart';
import 'package:callguard/features/spam/domain/entities/reputation_entity.dart';
import 'package:callguard/features/spam/domain/repositories/spam_repository.dart';
import 'package:callguard/features/spam/data/repositories/spam_repository_impl.dart';

enum SpamProviderState { initial, loading, loaded, error }

class SpamState {
  final SpamProviderState state;
  final ReputationEntity? reputation;
  final List<ReputationEntity> topSpamNumbers;
  final List<ReportEntity> reports;
  final String? errorMessage;
  final bool reportSubmitted;

  const SpamState({
    this.state = SpamProviderState.initial,
    this.reputation,
    this.topSpamNumbers = const [],
    this.reports = const [],
    this.errorMessage,
    this.reportSubmitted = false,
  });

  SpamState copyWith({
    SpamProviderState? state,
    ReputationEntity? reputation,
    List<ReputationEntity>? topSpamNumbers,
    List<ReportEntity>? reports,
    String? errorMessage,
    bool? reportSubmitted,
  }) {
    return SpamState(
      state: state ?? this.state,
      reputation: reputation ?? this.reputation,
      topSpamNumbers: topSpamNumbers ?? this.topSpamNumbers,
      reports: reports ?? this.reports,
      errorMessage: errorMessage ?? this.errorMessage,
      reportSubmitted: reportSubmitted ?? this.reportSubmitted,
    );
  }
}

class SpamNotifier extends StateNotifier<SpamState> {
  final SpamRepository _repository;

  SpamNotifier(this._repository) : super(const SpamState());

  Future<void> reportNumber(
    String phoneNumber,
    String category,
    String? description,
  ) async {
    state = state.copyWith(
      state: SpamProviderState.loading,
      reportSubmitted: false,
      errorMessage: null,
    );

    try {
      await _repository.reportNumber(phoneNumber, category, description);
      state = state.copyWith(
        state: SpamProviderState.loaded,
        reportSubmitted: true,
      );
    } on AppException catch (e) {
      state = state.copyWith(
        state: SpamProviderState.error,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        state: SpamProviderState.error,
        errorMessage: 'An unexpected error occurred',
      );
    }
  }

  Future<void> getReputation(String phoneNumber) async {
    state = state.copyWith(
      state: SpamProviderState.loading,
      errorMessage: null,
    );

    try {
      final reputation = await _repository.getReputation(phoneNumber);
      state = state.copyWith(
        state: SpamProviderState.loaded,
        reputation: reputation,
      );
    } on AppException catch (e) {
      state = state.copyWith(
        state: SpamProviderState.error,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        state: SpamProviderState.error,
        errorMessage: 'Failed to load reputation',
      );
    }
  }

  Future<void> getTopSpamNumbers({int limit = 50}) async {
    state = state.copyWith(
      state: SpamProviderState.loading,
      errorMessage: null,
    );

    try {
      final numbers = await _repository.getTopSpamNumbers(limit);
      state = state.copyWith(
        state: SpamProviderState.loaded,
        topSpamNumbers: numbers,
      );
    } on AppException catch (e) {
      state = state.copyWith(
        state: SpamProviderState.error,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        state: SpamProviderState.error,
        errorMessage: 'Failed to load spam numbers',
      );
    }
  }

  void reset() {
    state = const SpamState();
  }
}

final spamProvider =
    StateNotifierProvider.autoDispose<SpamNotifier, SpamState>((ref) {
  return SpamNotifier(ref.watch(spamRepositoryProvider));
});
