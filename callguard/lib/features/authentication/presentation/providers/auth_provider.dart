import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/network/supabase_service.dart';
import 'package:callguard/features/authentication/data/datasources/auth_local_datasource.dart';
import 'package:callguard/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:callguard/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:callguard/features/authentication/domain/entities/user_entity.dart';
import 'package:callguard/features/authentication/domain/repositories/auth_repository.dart';
import 'package:callguard/features/authentication/presentation/providers/auth_state_notifier.dart';

part 'auth_provider.freezed.dart';

@freezed
class AuthScreenState with _$AuthScreenState {
  const factory AuthScreenState.initial() = _ScreenInitial;
  const factory AuthScreenState.loading({String? message}) = _ScreenLoading;
  const factory AuthScreenState.otpSent({
    required String verificationId,
    required String phoneNumber,
  }) = _ScreenOtpSent;
  const factory AuthScreenState.authenticated(UserEntity user) = _ScreenAuthenticated;
  const factory AuthScreenState.unauthenticated() = _ScreenUnauthenticated;
  const factory AuthScreenState.error(String message) = _ScreenError;
}

final authRemoteDatasourceProvider = Provider<AuthRemoteDatasource>((ref) {
  try {
    return AuthRemoteDatasource(client: SupabaseService.client);
  } catch (_) {
    return AuthRemoteDatasource();
  }
});

final authLocalDatasourceProvider = Provider<AuthLocalDatasource>((ref) {
  return AuthLocalDatasource();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remote = ref.watch(authRemoteDatasourceProvider);
  final local = ref.watch(authLocalDatasourceProvider);
  return AuthRepositoryImpl(
    remoteDatasource: remote,
    localDatasource: local,
  );
});

final authNotifierProvider =
    StateNotifierProvider<AuthStateNotifier, AuthScreenState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthStateNotifier(repository);
});
