import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/authentication/data/datasources/auth_local_datasource.dart';
import 'package:callguard/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:callguard/features/authentication/data/models/user_model.dart';
import 'package:callguard/features/authentication/domain/entities/user_entity.dart';
import 'package:callguard/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;
  final AuthLocalDatasource _localDatasource;

  AuthRepositoryImpl({
    required AuthRemoteDatasource remoteDatasource,
    required AuthLocalDatasource localDatasource,
  })  : _remoteDatasource = remoteDatasource,
        _localDatasource = localDatasource;

  @override
  Future<UserEntity?> getCurrentUser() async {
    try {
      final user = await _remoteDatasource.getCurrentUser();
      if (user != null) {
        await _localDatasource.cacheUser(user);
        return user.toEntity();
      }
      final cached = await _localDatasource.getCachedUser();
      return cached?.toEntity();
    } on AppException {
      rethrow;
    } catch (e) {
      final cached = await _localDatasource.getCachedUser();
      return cached?.toEntity();
    }
  }

  @override
  Future<String> signInWithPhone(String phoneNumber) async {
    try {
      return await _remoteDatasource.signInWithPhone(phoneNumber);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(
        'Failed to send verification code. Please try again.',
        originalError: e,
      );
    }
  }

  @override
  Future<UserEntity> verifyOtp(String phoneNumber, String otp) async {
    try {
      final userModel = await _remoteDatasource.verifyOtp(
        phoneNumber: phoneNumber,
        otp: otp,
      );
      await _localDatasource.cacheUser(userModel);
      return userModel.toEntity();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(
        'Failed to verify code. Please try again.',
        originalError: e,
      );
    }
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    try {
      final userModel = await _remoteDatasource.signInWithGoogle();
      await _localDatasource.cacheUser(userModel);
      return userModel.toEntity();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(
        'Google sign-in failed. Please try again.',
        originalError: e,
      );
    }
  }

  @override
  Future<UserEntity> signInAnonymously() async {
    try {
      final userModel = await _remoteDatasource.signInAnonymously();
      await _localDatasource.cacheUser(userModel);
      return userModel.toEntity();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(
        'Anonymous sign-in failed. Please try again.',
        originalError: e,
      );
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await Future.wait([
        _remoteDatasource.signOut(),
        _localDatasource.clearCache(),
      ]);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(
        'Sign out failed. Please try again.',
        originalError: e,
      );
    }
  }

  @override
  Stream<UserEntity?> onAuthStateChanged() {
    return _remoteDatasource.onAuthStateChanged().map((userModel) {
      return userModel?.toEntity();
    });
  }
}
