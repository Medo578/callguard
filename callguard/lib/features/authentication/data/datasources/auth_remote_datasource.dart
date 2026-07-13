import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient, OtpType;
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/supabase_service.dart';
import 'package:callguard/features/authentication/data/models/user_model.dart';

class AuthRemoteDatasource {
  final SupabaseClient? _client;
  final bool _isDemo;

  AuthRemoteDatasource({SupabaseClient? client})
      : _client = client,
        _isDemo = client == null;

  SupabaseClient get _sb {
    if (_isDemo) {
      throw UnsupportedError('Supabase not available in demo mode');
    }
    return _client!;
  }

  static DateTime _parseCreatedAt(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
    return DateTime.now();
  }

  Future<UserModel?> getCurrentUser() async {
    if (_isDemo) return null;
    try {
      final user = _sb.auth.currentUser;
      if (user == null) return null;
      return UserModel(
        uid: user.id,
        displayName: user.userMetadata?['display_name'] as String?,
        phoneNumber: user.phone ?? '',
        email: user.email ?? '',
        createdAt: _parseCreatedAt(user.createdAt),
        lastLoginAt: DateTime.now(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<String> signInWithPhone(String phoneNumber) async {
    if (_isDemo) {
      return 'demo_verification_${DateTime.now().millisecondsSinceEpoch}';
    }
    await _sb.auth.signInWithOtp(phone: phoneNumber);
    return 'sent_${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<UserModel> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    if (_isDemo) {
      return UserModel(
        uid: 'demo_user_${DateTime.now().millisecondsSinceEpoch}',
        displayName: 'مستخدم',
        phoneNumber: '+966551234567',
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );
    }
    try {
      final response = await _sb.auth.verifyOTP(
        type: OtpType.sms,
        phone: phoneNumber,
        token: otp,
      );
      final user = response.user;
      if (user == null) {
        throw AuthException('Verification failed. Please try again.');
      }
      return UserModel(
        uid: user.id,
        displayName: user.userMetadata?['display_name'] as String?,
        phoneNumber: user.phone ?? '',
        createdAt: _parseCreatedAt(user.createdAt),
        lastLoginAt: DateTime.now(),
      );
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException('Verification failed: $e');
    }
  }

  Future<UserModel> signInWithGoogle() async {
    throw AuthException('Google sign-in is not available in demo mode.');
  }

  Future<UserModel> signInAnonymously() async {
    if (_isDemo) {
      return UserModel(
        uid: 'demo_user_${DateTime.now().millisecondsSinceEpoch}',
        displayName: 'ضيف',
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
        isAnonymous: true,
      );
    }
    try {
      final response = await _sb.auth.signInAnonymously();
      final user = response.user;
      if (user == null) {
        throw AuthException('Anonymous sign-in failed. Please try again.');
      }
      return UserModel(
        uid: user.id,
        displayName: 'ضيف',
        createdAt: _parseCreatedAt(user.createdAt),
        lastLoginAt: DateTime.now(),
        isAnonymous: true,
      );
    } catch (_) {
      return UserModel(
        uid: 'demo_user_${DateTime.now().millisecondsSinceEpoch}',
        displayName: 'ضيف',
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
        isAnonymous: true,
      );
    }
  }

  Future<void> signOut() async {
    if (_isDemo) return;
    try {
      await _sb.auth.signOut();
    } catch (_) {}
  }

  Stream<UserModel?> onAuthStateChanged() {
    if (_isDemo) return const Stream.empty();
    return _sb.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      if (user == null) return null;
      return UserModel(
        uid: user.id,
        displayName: user.userMetadata?['display_name'] as String?,
        phoneNumber: user.phone ?? '',
        createdAt: _parseCreatedAt(user.createdAt),
        lastLoginAt: DateTime.now(),
      );
    });
  }
}
