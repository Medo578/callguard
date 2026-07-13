import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/profile/data/models/profile_model.dart';

class ProfileLocalDataSource {
  final Box _box;

  ProfileLocalDataSource(this._box);

  static const _key = 'cached_profile';

  ProfileModel? getCachedProfile() {
    try {
      final data = _box.get(_key);
      if (data == null) return null;
      final json = jsonDecode(data as String) as Map<String, dynamic>;
      final timestamp = DateTime.parse(json['timestamp'] as String);
      if (DateTime.now().difference(timestamp).inDays > AppConstants.cacheMaxAgeInDays) {
        _box.delete(_key);
        return null;
      }
      return ProfileModel.fromJson(json['data'] as Map<String, dynamic>);
    } catch (e) {
      throw CacheException('Failed to read cached profile', originalError: e);
    }
  }

  Future<void> cacheProfile(ProfileModel profile) async {
    try {
      final data = jsonEncode({
        'data': profile.toJson(),
        'timestamp': DateTime.now().toIso8601String(),
      });
      await _box.put(_key, data);
    } catch (e) {
      throw CacheException('Failed to cache profile', originalError: e);
    }
  }

  Future<void> clearCache() async {
    try {
      await _box.delete(_key);
    } catch (e) {
      throw CacheException('Failed to clear profile cache', originalError: e);
    }
  }
}
