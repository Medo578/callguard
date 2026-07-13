import 'package:callguard/features/profile/domain/entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();
  Future<void> updateDisplayName(String name);
  Future<void> updatePhotoUrl(String url);
  Future<void> deleteAccount();
}
