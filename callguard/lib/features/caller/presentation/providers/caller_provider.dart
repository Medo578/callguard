import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/caller/domain/entities/caller_info_entity.dart';
import 'package:callguard/features/caller/domain/repositories/caller_repository.dart';
import 'package:callguard/features/caller/data/repositories/caller_repository_impl.dart';

enum CallerState { initial, loading, loaded, error, blocked }

class CallerProviderState {
  final CallerState state;
  final CallerInfoEntity? callerInfo;
  final String? errorMessage;
  final String? phoneNumber;

  const CallerProviderState({
    this.state = CallerState.initial,
    this.callerInfo,
    this.errorMessage,
    this.phoneNumber,
  });

  CallerProviderState copyWith({
    CallerState? state,
    CallerInfoEntity? callerInfo,
    String? errorMessage,
    String? phoneNumber,
  }) {
    return CallerProviderState(
      state: state ?? this.state,
      callerInfo: callerInfo ?? this.callerInfo,
      errorMessage: errorMessage ?? this.errorMessage,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}

class CallerNotifier extends StateNotifier<CallerProviderState> {
  final CallerRepository _repository;

  CallerNotifier(this._repository) : super(const CallerProviderState());

  Future<void> lookup(String phoneNumber) async {
    state = state.copyWith(
      state: CallerState.loading,
      phoneNumber: phoneNumber,
      errorMessage: null,
    );

    try {
      final isBlocked = await _repository.isBlocked(phoneNumber);
      if (isBlocked) {
        state = state.copyWith(state: CallerState.blocked);
        return;
      }

      final info = await _repository.getCallerInfo(phoneNumber);
      state = state.copyWith(
        state: CallerState.loaded,
        callerInfo: info,
      );
    } on AppException catch (e) {
      state = state.copyWith(
        state: CallerState.error,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        state: CallerState.error,
        errorMessage: 'An unexpected error occurred',
      );
    }
  }

  Future<void> report(
      String phoneNumber, String category, String? note) async {
    state = state.copyWith(state: CallerState.loading);

    try {
      await _repository.reportCaller(phoneNumber, category, note);
      await lookup(phoneNumber);
    } on AppException catch (e) {
      state = state.copyWith(
        state: CallerState.error,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        state: CallerState.error,
        errorMessage: 'Failed to submit report',
      );
    }
  }

  Future<void> block(String phoneNumber) async {
    try {
      await _repository.addToBlockList(phoneNumber);
      state = state.copyWith(state: CallerState.blocked);
    } on AppException catch (e) {
      state = state.copyWith(
        state: CallerState.error,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        state: CallerState.error,
        errorMessage: 'Failed to block number',
      );
    }
  }

  void reset() {
    state = const CallerProviderState();
  }
}

final callerProvider =
    StateNotifierProvider.autoDispose<CallerNotifier, CallerProviderState>(
  (ref) {
    return CallerNotifier(ref.watch(callerRepositoryProvider));
  },
);
