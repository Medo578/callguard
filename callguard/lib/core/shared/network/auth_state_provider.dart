import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'auth_state.dart';
import '../constants/app_constants.dart';

final authStateProvider = Provider<AuthState>((ref) {
  return const AuthState.unauthenticated();
});
