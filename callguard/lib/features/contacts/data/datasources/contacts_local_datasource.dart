import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/di/providers.dart';
import 'package:callguard/features/contacts/data/models/contact_model.dart';

final contactsLocalDataSourceProvider = Provider<ContactsLocalDataSource>((ref) {
  final box = ref.watch(hiveCacheProvider);
  return ContactsLocalDataSource(box);
});

class ContactsLocalDataSource {
  final Box _box;
  static const _cacheKey = 'cached_contacts';

  ContactsLocalDataSource(this._box);

  List<ContactModel>? getCachedContacts() {
    final data = _box.get(_cacheKey);
    if (data == null) return null;

    final entry = jsonDecode(data as String) as Map<String, dynamic>;
    final timestamp = DateTime.parse(entry['timestamp'] as String);
    if (DateTime.now().difference(timestamp).inDays >
        AppConstants.cacheMaxAgeInDays) {
      _box.delete(_cacheKey);
      return null;
    }

    final list = entry['contacts'] as List<dynamic>;
    return list
        .map((e) => ContactModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> cacheContacts(List<ContactModel> contacts) async {
    final entry = jsonEncode({
      'contacts': contacts.map((c) => c.toJson()).toList(),
      'timestamp': DateTime.now().toIso8601String(),
    });
    await _box.put(_cacheKey, entry);
  }

  List<ContactModel> searchLocal(String query) {
    final contacts = getCachedContacts();
    if (contacts == null) return [];

    final lowerQuery = query.toLowerCase();
    return contacts.where((contact) {
      return contact.name.toLowerCase().contains(lowerQuery) ||
          contact.normalizedPhoneNumber.contains(query);
    }).toList();
  }

  Future<void> clearCache() async {
    await _box.delete(_cacheKey);
  }
}
