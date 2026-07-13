import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/network/network_info.dart';
import 'package:callguard/features/contacts/data/repositories/contacts_repository_impl.dart';
import 'package:callguard/features/contacts/domain/entities/contact_entity.dart';
import 'package:callguard/features/contacts/domain/repositories/contacts_repository.dart';

enum ContactsStateStatus { initial, loading, loaded, error, permissionRequired }

class ContactsState {
  final ContactsStateStatus status;
  final List<ContactEntity> contacts;
  final List<ContactEntity> filteredContacts;
  final String? errorMessage;
  final String searchQuery;

  const ContactsState({
    this.status = ContactsStateStatus.initial,
    this.contacts = const [],
    this.filteredContacts = const [],
    this.errorMessage,
    this.searchQuery = '',
  });

  ContactsState copyWith({
    ContactsStateStatus? status,
    List<ContactEntity>? contacts,
    List<ContactEntity>? filteredContacts,
    String? errorMessage,
    String? searchQuery,
  }) {
    return ContactsState(
      status: status ?? this.status,
      contacts: contacts ?? this.contacts,
      filteredContacts: filteredContacts ?? this.filteredContacts,
      errorMessage: errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class ContactsNotifier extends StateNotifier<ContactsState> {
  final ContactsRepository _repository;
  final NetworkInfo _networkInfo;

  ContactsNotifier(this._repository, this._networkInfo)
      : super(const ContactsState());

  Future<void> loadContacts() async {
    state = state.copyWith(status: ContactsStateStatus.loading);
    try {
      final contacts = await _repository.getContacts();
      state = state.copyWith(
        status: ContactsStateStatus.loaded,
        contacts: contacts,
        filteredContacts: contacts,
      );
    } catch (e) {
      state = state.copyWith(
        status: ContactsStateStatus.error,
        errorMessage: _formatError(e),
      );
    }
  }

  Future<void> syncContacts() async {
    state = state.copyWith(status: ContactsStateStatus.loading);
    try {
      final isConnected = await _networkInfo.isConnected;
      if (!isConnected) {
        state = state.copyWith(
          status: ContactsStateStatus.error,
          errorMessage: 'No internet connection',
        );
        return;
      }

      await _repository.syncContacts();
      final contacts = await _repository.getContacts();
      state = state.copyWith(
        status: ContactsStateStatus.loaded,
        contacts: contacts,
        filteredContacts: contacts,
        searchQuery: '',
      );
    } catch (e) {
      state = state.copyWith(
        status: ContactsStateStatus.error,
        errorMessage: _formatError(e),
      );
    }
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
    if (query.isEmpty) {
      state = state.copyWith(filteredContacts: state.contacts);
      return;
    }

    _repository.searchContacts(query).then((results) {
      if (state.searchQuery == query) {
        state = state.copyWith(filteredContacts: results);
      }
    });
  }

  String _formatError(Object error) {
    if (error is AppException) return error.message;
    if (error is PermissionException) {
      state = state.copyWith(status: ContactsStateStatus.permissionRequired);
      return error.message;
    }
    return 'An unexpected error occurred';
  }
}

final contactsProvider = StateNotifierProvider<ContactsNotifier, ContactsState>((ref) {
  final repository = ref.watch(contactsRepositoryProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  return ContactsNotifier(repository, networkInfo);
});
