import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/network/firebase_providers.dart';
import 'package:callguard/features/admin/domain/entities/admin_stats_entity.dart';
import 'package:callguard/features/admin/domain/entities/reported_number_entity.dart';
import 'package:callguard/features/admin/domain/entities/log_entry_entity.dart';
import 'package:callguard/features/admin/domain/repositories/admin_repository.dart';
import 'package:callguard/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:callguard/features/admin/data/repositories/admin_repository_impl.dart';
import 'package:callguard/features/profile/domain/entities/profile_entity.dart';

enum AdminStatus { initial, loading, loaded, error }

class AdminStatsState {
  final AdminStatus status;
  final AdminStatsEntity? stats;
  final String? error;

  const AdminStatsState({
    this.status = AdminStatus.initial,
    this.stats,
    this.error,
  });

  AdminStatsState copyWith({AdminStatus? status, AdminStatsEntity? stats, String? error}) {
    return AdminStatsState(
      status: status ?? this.status,
      stats: stats ?? this.stats,
      error: error ?? this.error,
    );
  }
}

class AdminNumbersState {
  final AdminStatus status;
  final List<ReportedNumberEntity> numbers;
  final int currentPage;
  final bool hasMore;
  final String? error;

  const AdminNumbersState({
    this.status = AdminStatus.initial,
    this.numbers = const [],
    this.currentPage = 0,
    this.hasMore = true,
    this.error,
  });

  AdminNumbersState copyWith({
    AdminStatus? status,
    List<ReportedNumberEntity>? numbers,
    int? currentPage,
    bool? hasMore,
    String? error,
  }) {
    return AdminNumbersState(
      status: status ?? this.status,
      numbers: numbers ?? this.numbers,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      error: error ?? this.error,
    );
  }
}

class AdminUsersState {
  final AdminStatus status;
  final ProfileEntity? user;
  final String? error;

  const AdminUsersState({
    this.status = AdminStatus.initial,
    this.user,
    this.error,
  });

  AdminUsersState copyWith({AdminStatus? status, ProfileEntity? user, String? error}) {
    return AdminUsersState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }
}

class AdminLogsState {
  final AdminStatus status;
  final List<LogEntryEntity> logs;
  final int currentPage;
  final bool hasMore;
  final String? error;

  const AdminLogsState({
    this.status = AdminStatus.initial,
    this.logs = const [],
    this.currentPage = 0,
    this.hasMore = true,
    this.error,
  });

  AdminLogsState copyWith({
    AdminStatus? status,
    List<LogEntryEntity>? logs,
    int? currentPage,
    bool? hasMore,
    String? error,
  }) {
    return AdminLogsState(
      status: status ?? this.status,
      logs: logs ?? this.logs,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      error: error ?? this.error,
    );
  }
}

class AdminNotifier extends StateNotifier<AdminNotifierState> {
  final AdminRepository _repository;

  AdminNotifier(this._repository) : super(AdminNotifierState());

  Future<void> loadStats() async {
    state = state.copyWith(statsState: state.statsState.copyWith(status: AdminStatus.loading));
    try {
      final stats = await _repository.getStats();
      state = state.copyWith(statsState: AdminStatsState(status: AdminStatus.loaded, stats: stats));
    } catch (e) {
      state = state.copyWith(statsState: AdminStatsState(status: AdminStatus.error, error: e.toString()));
    }
  }

  Future<void> loadReportedNumbers({bool refresh = false}) async {
    if (refresh) {
      state = state.copyWith(numbersState: const AdminNumbersState());
    }
    final currentState = state.numbersState;
    if (currentState.status == AdminStatus.loading || !currentState.hasMore) return;

    state = state.copyWith(numbersState: currentState.copyWith(status: AdminStatus.loading));
    try {
      final page = refresh ? 0 : currentState.currentPage;
      final numbers = await _repository.getReportedNumbers(
        page: page,
        limit: 20,
      );
      final allNumbers = refresh ? numbers : [...currentState.numbers, ...numbers];
      state = state.copyWith(
        numbersState: AdminNumbersState(
          status: AdminStatus.loaded,
          numbers: allNumbers,
          currentPage: page + 1,
          hasMore: numbers.length >= 20,
        ),
      );
    } catch (e) {
      state = state.copyWith(
        numbersState: currentState.copyWith(status: AdminStatus.error, error: e.toString()),
      );
    }
  }

  Future<void> blockNumber(String phoneNumber) async {
    try {
      await _repository.blockNumber(phoneNumber);
      await loadReportedNumbers(refresh: true);
    } catch (e) {
      state = state.copyWith(
        numbersState: state.numbersState.copyWith(error: e.toString()),
      );
    }
  }

  Future<void> unblockNumber(String phoneNumber) async {
    try {
      await _repository.unblockNumber(phoneNumber);
      await loadReportedNumbers(refresh: true);
    } catch (e) {
      state = state.copyWith(
        numbersState: state.numbersState.copyWith(error: e.toString()),
      );
    }
  }

  Future<void> verifyNumber(String phoneNumber) async {
    try {
      await _repository.verifyNumber(phoneNumber);
      await loadReportedNumbers(refresh: true);
    } catch (e) {
      state = state.copyWith(
        numbersState: state.numbersState.copyWith(error: e.toString()),
      );
    }
  }

  Future<void> deleteReport(String reportId) async {
    try {
      await _repository.deleteReport(reportId);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> searchUser(String uid) async {
    state = state.copyWith(usersState: const AdminUsersState(status: AdminStatus.loading));
    try {
      final user = await _repository.getUserByUid(uid);
      state = state.copyWith(
        usersState: AdminUsersState(status: AdminStatus.loaded, user: user),
      );
    } catch (e) {
      state = state.copyWith(
        usersState: AdminUsersState(status: AdminStatus.error, error: e.toString()),
      );
    }
  }

  Future<void> banUser(String uid) async {
    try {
      await _repository.banUser(uid);
    } catch (e) {
      state = state.copyWith(
        usersState: state.usersState.copyWith(error: e.toString()),
      );
    }
  }

  Future<void> loadActivityLogs({bool refresh = false}) async {
    if (refresh) {
      state = state.copyWith(logsState: const AdminLogsState());
    }
    final currentState = state.logsState;
    if (currentState.status == AdminStatus.loading || !currentState.hasMore) return;

    state = state.copyWith(logsState: currentState.copyWith(status: AdminStatus.loading));
    try {
      final page = refresh ? 0 : currentState.currentPage;
      final logs = await _repository.getActivityLogs(page: page, limit: 20);
      final allLogs = refresh ? logs : [...currentState.logs, ...logs];
      state = state.copyWith(
        logsState: AdminLogsState(
          status: AdminStatus.loaded,
          logs: allLogs,
          currentPage: page + 1,
          hasMore: logs.length >= 20,
        ),
      );
    } catch (e) {
      state = state.copyWith(
        logsState: currentState.copyWith(status: AdminStatus.error, error: e.toString()),
      );
    }
  }
}

class AdminNotifierState {
  final AdminStatsState statsState;
  final AdminNumbersState numbersState;
  final AdminUsersState usersState;
  final AdminLogsState logsState;
  final String? error;

  const AdminNotifierState({
    this.statsState = const AdminStatsState(),
    this.numbersState = const AdminNumbersState(),
    this.usersState = const AdminUsersState(),
    this.logsState = const AdminLogsState(),
    this.error,
  });

  AdminNotifierState copyWith({
    AdminStatsState? statsState,
    AdminNumbersState? numbersState,
    AdminUsersState? usersState,
    AdminLogsState? logsState,
    String? error,
  }) {
    return AdminNotifierState(
      statsState: statsState ?? this.statsState,
      numbersState: numbersState ?? this.numbersState,
      usersState: usersState ?? this.usersState,
      logsState: logsState ?? this.logsState,
      error: error ?? this.error,
    );
  }
}

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  final firestore = ref.watch(firebaseFirestoreProvider);
  final auth = ref.watch(firebaseAuthProvider);
  final dataSource = AdminRemoteDataSource(firestore, auth);
  return AdminRepositoryImpl(dataSource);
});

final adminProvider = StateNotifierProvider<AdminNotifier, AdminNotifierState>((ref) {
  final repository = ref.watch(adminRepositoryProvider);
  return AdminNotifier(repository);
});
