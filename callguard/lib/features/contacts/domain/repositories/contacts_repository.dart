import 'package:callguard/features/contacts/domain/entities/contact_entity.dart';

abstract class ContactsRepository {
  Future<List<ContactEntity>> getContacts();

  Future<void> syncContacts();

  Future<ContactEntity?> getContactByPhone(String phone);

  Future<List<ContactEntity>> searchContacts(String query);
}
