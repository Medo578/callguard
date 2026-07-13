import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/network_info.dart';
import 'package:callguard/features/contacts/domain/entities/contact_entity.dart';
import 'package:callguard/features/contacts/domain/repositories/contacts_repository.dart';
import 'package:callguard/features/contacts/data/datasources/contacts_remote_datasource.dart';
import 'package:callguard/features/contacts/data/datasources/contacts_local_datasource.dart';
import 'package:callguard/features/contacts/data/datasources/device_contacts_datasource.dart';
import 'package:callguard/features/contacts/data/models/contact_model.dart';
import 'package:callguard/core/shared/network/auth_state.dart';
import 'package:callguard/core/shared/network/auth_state_provider.dart';

final contactsRepositoryProvider = Provider<ContactsRepository>((ref) {
  final remote = ref.watch(contactsRemoteDataSourceProvider);
  final local = ref.watch(contactsLocalDataSourceProvider);
  final device = ref.watch(deviceContactsDataSourceProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  final authState = ref.watch(authStateProvider);
  return ContactsRepositoryImpl(
    remoteDataSource: remote,
    localDataSource: local,
    deviceDataSource: device,
    networkInfo: networkInfo,
    authState: authState,
  );
});

class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsRemoteDataSource remoteDataSource;
  final ContactsLocalDataSource localDataSource;
  final DeviceContactsDataSource deviceDataSource;
  final NetworkInfo networkInfo;
  final AuthState authState;

  ContactsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.deviceDataSource,
    required this.networkInfo,
    required this.authState,
  });

  String? get _uid {
    return authState.maybeWhen(
      authenticated: (uid, phone) => uid,
      orElse: () => null,
    );
  }

  @override
  Future<List<ContactEntity>> getContacts() async {
    final cached = localDataSource.getCachedContacts();
    if (cached != null && cached.isNotEmpty) {
      return cached.map((m) => m.toEntity()).toList();
    }

    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      return [];
    }

    final uid = _uid;
    if (uid == null) return [];

    try {
      final remote = await remoteDataSource.fetchContacts(uid: uid);
      await localDataSource.cacheContacts(remote);
      return remote.map((m) => m.toEntity()).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> syncContacts() async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      throw NetworkException('No internet connection');
    }

    final hasPermission = await deviceDataSource.hasPermission();
    if (!hasPermission) {
      final granted = await deviceDataSource.requestPermission();
      if (!granted) {
        throw PermissionException('Contacts permission not granted');
      }
    }

    final deviceContacts = await deviceDataSource.readContacts();
    final uid = _uid;
    if (uid == null) {
      throw AuthException('User not authenticated');
    }

    final existing = await remoteDataSource.fetchContacts(uid: uid);
    final existingMap = {
      for (final c in existing) c.normalizedPhoneNumber: c,
    };

    final newModels = <ContactModel>[];
    for (final dc in deviceContacts) {
      final phone = dc['normalizedPhone'] as String? ?? '';
      final name = dc['name'] as String? ?? 'Unknown';
      if (phone.isEmpty) continue;

      if (existingMap.containsKey(phone)) {
        continue;
      }

      final model = ContactModel(
        id: '${uid}_${phone.replaceAll(RegExp(r'[+\s\-\(\)]'), '')}',
        name: name,
        normalizedPhoneNumber: phone,
        lastUpdated: DateTime.now(),
        isSynced: false,
      );
      newModels.add(model);
    }

    if (newModels.isNotEmpty) {
      await remoteDataSource.uploadContacts(uid: uid, contacts: newModels);
    }

    final allRemote = await remoteDataSource.fetchContacts(uid: uid);
    await localDataSource.cacheContacts(allRemote);
  }

  @override
  Future<ContactEntity?> getContactByPhone(String phone) async {
    final cached = localDataSource.getCachedContacts();
    if (cached != null) {
      final match = cached.where(
        (c) => c.normalizedPhoneNumber == phone,
      );
      if (match.isNotEmpty) return match.first.toEntity();
    }

    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return null;

    final uid = _uid;
    if (uid == null) return null;

    try {
      final remote = await remoteDataSource.getContactByPhone(uid: uid, phone: phone);
      return remote?.toEntity();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<ContactEntity>> searchContacts(String query) async {
    if (query.isEmpty) return getContacts();

    final cached = localDataSource.searchLocal(query);
    if (cached.isNotEmpty) {
      return cached.map((m) => m.toEntity()).toList();
    }

    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return [];

    final uid = _uid;
    if (uid == null) return [];

    try {
      final remote = await remoteDataSource.searchContacts(uid: uid, query: query);
      return remote.map((m) => m.toEntity()).toList();
    } catch (e) {
      return [];
    }
  }
}
