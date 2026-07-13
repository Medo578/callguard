import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/authentication/domain/repositories/auth_repository.dart';
import 'package:callguard/features/authentication/presentation/providers/auth_provider.dart';

class AuthStateNotifier extends StateNotifier<AuthScreenState> {
  final AuthRepository _repository;

  AuthStateNotifier(this._repository) : super(const AuthScreenState.initial());

  Future<void> checkAuthStatus() async {
    state = const AuthScreenState.loading();
    try {
      final user = await _repository.getCurrentUser();
      if (user != null) {
        state = AuthScreenState.authenticated(user);
      } else {
        state = const AuthScreenState.unauthenticated();
      }
    } on AppException catch (e) {
      state = AuthScreenState.error(e.message);
    } catch (e) {
      state = const AuthScreenState.unauthenticated();
    }
  }

  Future<void> signInWithPhone(String phoneNumber) async {
    state = const AuthScreenState.loading(message: 'Sending verification code...');
    try {
      final verificationId = await _repository.signInWithPhone(phoneNumber);
      state = AuthScreenState.otpSent(
        verificationId: verificationId,
        phoneNumber: phoneNumber,
      );
    } on AppException catch (e) {
      state = AuthScreenState.error(e.message);
    } catch (e) {
      state = const AuthScreenState.error('Failed to send verification code.');
    }
  }

  Future<void> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    state = const AuthScreenState.loading(message: 'Verifying code...');
    try {
      final user = await _repository.verifyOtp(phoneNumber, otp);
      state = AuthScreenState.authenticated(user);
    } on AppException catch (e) {
      state = AuthScreenState.error(e.message);
    } catch (e) {
      state = const AuthScreenState.error('Invalid verification code.');
    }
  }

  Future<void> signInWithGoogle() async {
    state = const AuthScreenState.loading(message: 'Signing in with Google...');
    try {
      final user = await _repository.signInWithGoogle();
      state = AuthScreenState.authenticated(user);
    } on AppException catch (e) {
      state = AuthScreenState.error(e.message);
    } catch (e) {
      state = const AuthScreenState.error('Google sign-in failed.');
    }
  }

  Future<void> signInAnonymously() async {
    state = const AuthScreenState.loading(message: 'Signing in...');
    try {
      final user = await _repository.signInAnonymously();
      state = AuthScreenState.authenticated(user);
    } on AppException catch (e) {
      state = AuthScreenState.error(e.message);
    } catch (e) {
      state = const AuthScreenState.error('Anonymous sign-in failed.');
    }
  }

  Future<void> signOut() async {
    state = const AuthScreenState.loading();
    try {
      await _repository.signOut();
      state = const AuthScreenState.unauthenticated();
    } on AppException catch (e) {
      state = AuthScreenState.error(e.message);
    } catch (e) {
      state = const AuthScreenState.error('Sign out failed.');
    }
  }
}
