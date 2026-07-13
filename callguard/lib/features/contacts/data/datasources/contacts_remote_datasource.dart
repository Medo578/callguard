import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/network/supabase_service.dart';
import 'package:callguard/features/contacts/data/models/contact_model.dart';

final contactsRemoteDataSourceProvider = Provider<ContactsRemoteDataSource>((ref) {
  try {
    return ContactsRemoteDataSource(client: SupabaseService.client);
  } catch (_) {
    return ContactsRemoteDataSource();
  }
});

class ContactsRemoteDataSource {
  final SupabaseClient? _client;
  final bool _isDemo;

  ContactsRemoteDataSource({SupabaseClient? client})
      : _client = client,
        _isDemo = AppConstants.isDemo || client == null;

  Future<List<ContactModel>> fetchContacts({required String uid}) async {
    if (_isDemo) {
      return _demoContacts();
    }
    final data = await _client!
        .from('contacts')
        .select('*')
        .eq('user_id', uid)
        .order('name');

    return data
        .map((row) => ContactModel.fromJson(
            SupabaseService.snakeToCamel(row)))
        .toList();
  }

  Future<void> uploadContacts({
    required String uid,
    required List<ContactModel> contacts,
  }) async {
    if (_isDemo) return;
    final rows = contacts.map((c) => c.toJson()).map((json) => {
      'id': json['id'],
      'user_id': uid,
      'name': json['name'],
      'normalized_phone_number': json['normalizedPhoneNumber'],
      'last_updated': (json['lastUpdated'] as DateTime).toIso8601String(),
      'is_synced': json['isSynced'] ?? false,
    }).toList();
    await _client!.from('contacts').upsert(rows);
  }

  Future<ContactModel?> getContactByPhone({
    required String uid,
    required String phone,
  }) async {
    if (_isDemo) return null;
    final data = await _client!
        .from('contacts')
        .select('*')
        .eq('user_id', uid)
        .eq('normalized_phone_number', phone)
        .limit(1)
        .maybeSingle();
    if (data == null) return null;
    return ContactModel.fromJson(SupabaseService.snakeToCamel(data));
  }

  Future<List<ContactModel>> searchContacts({
    required String uid,
    required String query,
  }) async {
    if (_isDemo) return _demoContacts();
    final data = await _client!
        .from('contacts')
        .select('*')
        .eq('user_id', uid)
        .ilike('name', '%$query%')
        .order('name');
    return data
        .map((row) => ContactModel.fromJson(
            SupabaseService.snakeToCamel(row)))
        .toList();
  }

  Future<void> deleteContact({required String uid, required String contactId}) async {
    if (_isDemo) return;
    await _client!
        .from('contacts')
        .delete()
        .eq('user_id', uid)
        .eq('id', contactId);
  }

  List<ContactModel> _demoContacts() {
    return [
      ContactModel(
        id: 'demo_1', name: 'أحمد محمود',
        normalizedPhoneNumber: '+966551234567',
        lastUpdated: DateTime.now(), isSynced: true,
      ),
      ContactModel(
        id: 'demo_2', name: 'سارة أحمد',
        normalizedPhoneNumber: '+966501112233',
        lastUpdated: DateTime.now(), isSynced: true,
      ),
      ContactModel(
        id: 'demo_3', name: 'محمد علي',
        normalizedPhoneNumber: '+966509998877',
        lastUpdated: DateTime.now(), isSynced: true,
      ),
      ContactModel(
        id: 'demo_4', name: 'نورة خالد',
        normalizedPhoneNumber: '+966555554444',
        lastUpdated: DateTime.now(), isSynced: true,
      ),
      ContactModel(
        id: 'demo_5', name: 'فهد عبدالله',
        normalizedPhoneNumber: '+966507776655',
        lastUpdated: DateTime.now(), isSynced: true,
      ),
    ];
  }
}
