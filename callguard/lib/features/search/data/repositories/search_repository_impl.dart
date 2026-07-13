import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/network/network_info.dart';
import 'package:callguard/core/shared/network/auth_state.dart';
import 'package:callguard/core/shared/utils/phone_validator.dart';
import 'package:callguard/features/search/domain/entities/search_result_entity.dart';
import 'package:callguard/features/search/domain/repositories/search_repository.dart';
import 'package:callguard/features/search/data/datasources/search_remote_datasource.dart';
import 'package:callguard/features/search/data/datasources/search_local_datasource.dart';
import 'package:callguard/features/search/data/models/search_result_model.dart';
import 'package:callguard/core/shared/network/auth_state_provider.dart';

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  final remote = ref.watch(searchRemoteDataSourceProvider);
  final local = ref.watch(searchLocalDataSourceProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  final authState = ref.watch(authStateProvider);
  return SearchRepositoryImpl(
    remoteDataSource: remote,
    localDataSource: local,
    networkInfo: networkInfo,
    authState: authState,
  );
});

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;
  final SearchLocalDataSource localDataSource;
  final NetworkInfo networkInfo;
  final AuthState authState;

  SearchRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
    required this.authState,
  });

  int _searchCount = 0;
  DateTime _windowStart = DateTime.now();

  @override
  Future<SearchResultEntity?> searchByPhone(String phoneNumber) async {
    if (!PhoneValidator.isValid(phoneNumber)) {
      throw ValidationException('Invalid phone number format');
    }

    _checkRateLimit();

    final cached = localDataSource.getCachedResult(phoneNumber);
    if (cached != null) {
      await localDataSource.addToHistory(phoneNumber);
      return cached.toEntity();
    }

    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      throw NetworkException('No internet connection');
    }

    try {
      final remote = await remoteDataSource.searchByPhone(phoneNumber);
      if (remote != null) {
        await localDataSource.cacheResult(remote);
      }
      await localDataSource.addToHistory(phoneNumber);
      return remote?.toEntity();
    } catch (e) {
      if (e is AppException) rethrow;
      throw ServerException('Failed to search phone number');
    }
  }

  @override
  Future<List<String>> searchHistory() async {
    return localDataSource.searchHistory();
  }

  @override
  Future<void> clearHistory() async {
    await localDataSource.clearHistory();
  }

  @override
  Future<void> reportNumber(
    String phoneNumber,
    String category,
    String? note,
  ) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      throw NetworkException('No internet connection');
    }

    final uid = authState.maybeWhen(
      authenticated: (uid, phone) => uid,
      orElse: () => null,
    );

    try {
      await remoteDataSource.reportNumber(
        phoneNumber: phoneNumber,
        category: category,
        note: note,
        reporterId: uid,
      );
    } catch (e) {
      throw ServerException('Failed to submit report');
    }
  }

  void _checkRateLimit() {
    final now = DateTime.now();
    if (now.difference(_windowStart).inMinutes >= 1) {
      _searchCount = 0;
      _windowStart = now;
    }

    if (_searchCount >= AppConstants.maxSearchesPerMinute) {
      throw RateLimitException(
        'Search limit exceeded. Please wait a moment.',
      );
    }

    _searchCount++;
  }
}
