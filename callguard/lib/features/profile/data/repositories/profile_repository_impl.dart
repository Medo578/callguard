import 'package:callguard/core/shared/errors/failure.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/features/profile/domain/entities/profile_entity.dart';
import 'package:callguard/features/profile/domain/repositories/profile_repository.dart';
import 'package:callguard/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:callguard/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:callguard/features/profile/data/models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remoteDataSource;
  final ProfileLocalDataSource _localDataSource;

  ProfileRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<ProfileEntity> getProfile() async {
    try {
      final cached = _localDataSource.getCachedProfile();
      if (cached != null) {
        return cached.toEntity();
      }

      final remote = await _remoteDataSource.fetchProfile();
      await _localDataSource.cacheProfile(remote);
      return remote.toEntity();
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<void> updateDisplayName(String name) async {
    try {
      await _remoteDataSource.updateDisplayName(name);
      await _localDataSource.clearCache();
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<void> updatePhotoUrl(String url) async {
    try {
      await _remoteDataSource.updatePhotoUrl(url);
      await _localDataSource.clearCache();
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  @override
  Future<void> deleteAccount() async {
    try {
      await _remoteDataSource.deleteAccount();
      await _localDataSource.clearCache();
    } on AppException catch (e) {
      throw _mapFailure(e);
    }
  }

  Failure _mapFailure(AppException e) {
    return switch (e) {
      ServerException s => ServerFailure(s.message, statusCode: int.tryParse(s.code ?? '')),
      CacheException c => CacheFailure(c.message),
      NotFoundException n => NotFoundFailure(n.message),
      _ => ServerFailure(e.message),
    };
  }
}
