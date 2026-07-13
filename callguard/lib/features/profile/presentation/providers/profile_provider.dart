import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/di/providers.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/features/profile/domain/entities/profile_entity.dart';
import 'package:callguard/features/profile/domain/repositories/profile_repository.dart';
import 'package:callguard/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:callguard/features/profile/data/datasources/profile_local_datasource.dart';
import 'package:callguard/features/profile/data/repositories/profile_repository_impl.dart';

enum ProfileStateStatus { initial, loading, loaded, error }

class ProfileState {
  final ProfileStateStatus status;
  final ProfileEntity? profile;
  final String? error;

  const ProfileState({
    this.status = ProfileStateStatus.initial,
    this.profile,
    this.error,
  });

  ProfileState copyWith({
    ProfileStateStatus? status,
    ProfileEntity? profile,
    String? error,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      error: error ?? this.error,
    );
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  final ProfileRepository _repository;

  ProfileNotifier(this._repository) : super(const ProfileState());

  Future<void> loadProfile() async {
    state = state.copyWith(status: ProfileStateStatus.loading);
    try {
      final profile = await _repository.getProfile();
      state = state.copyWith(status: ProfileStateStatus.loaded, profile: profile);
    } catch (e) {
      state = state.copyWith(status: ProfileStateStatus.error, error: e.toString());
    }
  }

  Future<void> updateName(String name) async {
    if (name.trim().isEmpty) return;
    try {
      await _repository.updateDisplayName(name.trim());
      await loadProfile();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> updatePhoto(String url) async {
    try {
      await _repository.updatePhotoUrl(url);
      await loadProfile();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> deleteAccount() async {
    try {
      await _repository.deleteAccount();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final box = ref.watch(hiveCacheProvider);
  final remoteDataSource = ProfileRemoteDataSource();
  final localDataSource = ProfileLocalDataSource(box);
  return ProfileRepositoryImpl(remoteDataSource, localDataSource);
});

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  final repository = ref.watch(profileRepositoryProvider);
  return ProfileNotifier(repository);
});
