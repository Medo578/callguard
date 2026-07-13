import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> getCurrentUser();
  Future<String> signInWithPhone(String phoneNumber);
  Future<UserEntity> verifyOtp(String phoneNumber, String otp);
  Future<UserEntity> signInWithGoogle();
  Future<UserEntity> signInAnonymously();
  Future<void> signOut();
  Stream<UserEntity?> onAuthStateChanged();
}
