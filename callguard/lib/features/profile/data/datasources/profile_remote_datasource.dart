import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/network/supabase_service.dart';
import 'package:callguard/features/profile/data/models/profile_model.dart';

class ProfileRemoteDataSource {
  final SupabaseClient? _client;
  final bool _isDemo;

  ProfileRemoteDataSource({SupabaseClient? client})
      : _client = client,
        _isDemo = AppConstants.isDemo || client == null;

  String get _uid {
    if (_isDemo) return 'demo_user_001';
    try {
      return _client!.auth.currentUser?.id ?? '';
    } catch (_) {
      return '';
    }
  }

  Future<ProfileModel> fetchProfile() async {
    if (_isDemo) {
      return ProfileModel(
        uid: 'demo_user_001',
        displayName: 'أحمد محمود',
        phoneNumber: '+966551234567',
        email: 'ahmed@example.com',
        totalReports: 15,
        totalSearches: 42,
        memberSince: DateTime(2025, 1, 15),
        isVerified: true,
        photoUrl: null,
      );
    }
    try {
      final uid = _uid;
      if (uid.isEmpty) throw NotFoundException('No user signed in');
      final data = await _client!
          .from('profiles')
          .select('*')
          .eq('uid', uid)
          .limit(1)
          .maybeSingle();
      if (data != null) {
        final camel = SupabaseService.snakeToCamel(data);
        return ProfileModel.fromJson({'uid': uid, ...camel});
      }
    } catch (_) {}
    return ProfileModel(
      uid: 'demo_user_001',
      displayName: 'أحمد محمود',
      phoneNumber: '+966551234567',
      email: 'ahmed@example.com',
      totalReports: 15,
      totalSearches: 42,
      memberSince: DateTime(2025, 1, 15),
      isVerified: true,
      photoUrl: null,
    );
  }

  Future<void> updateDisplayName(String name) async {
    if (_isDemo || _uid.isEmpty) return;
    try {
      await _client!
          .from('profiles')
          .update({'display_name': name})
          .eq('uid', _uid);
    } catch (_) {}
  }

  Future<void> updatePhotoUrl(String url) async {
    if (_isDemo || _uid.isEmpty) return;
    try {
      await _client!
          .from('profiles')
          .update({'photo_url': url})
          .eq('uid', _uid);
    } catch (_) {}
  }

  Future<void> deleteAccount() async {
    if (_isDemo || _uid.isEmpty) return;
    try {
      await _client!.from('profiles').delete().eq('uid', _uid);
      await _client!.auth.signOut();
    } catch (_) {}
  }
}
