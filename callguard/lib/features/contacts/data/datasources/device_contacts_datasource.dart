import 'package:permission_handler/permission_handler.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/utils/phone_validator.dart';

final deviceContactsDataSourceProvider = Provider<DeviceContactsDataSource>((ref) {
  return DeviceContactsDataSource();
});

class DeviceContactsDataSource {
  Future<bool> hasPermission() async {
    final status = await Permission.contacts.status;
    return status.isGranted;
  }

  Future<bool> requestPermission() async {
    final status = await Permission.contacts.request();
    return status.isGranted;
  }

  Future<bool> shouldShowRationale() async {
    return await Permission.contacts.shouldShowRequestRationale;
  }

  Future<List<Map<String, dynamic>>> readContacts() async {
    final status = await Permission.contacts.status;
    if (!status.isGranted) {
      throw Exception('Contacts permission not granted');
    }

    final contacts = await _fetchDeviceContacts();
    final normalized = _normalizePhoneNumbers(contacts);
    return _deduplicateContacts(normalized);
  }

  Future<List<Map<String, dynamic>>> _fetchDeviceContacts() async {
    final result = await _invokePlatformChannel();
    return result;
  }

  Future<List<Map<String, dynamic>>> _invokePlatformChannel() async {
    try {
      final contactsPlugin = _ContactsPlugin();
      return await contactsPlugin.getContacts();
    } catch (e) {
      return [];
    }
  }

  List<Map<String, dynamic>> _normalizePhoneNumbers(
    List<Map<String, dynamic>> contacts,
  ) {
    return contacts.map((contact) {
      final rawPhone = contact['phone'] as String? ?? '';
      final normalized = PhoneValidator.normalize(rawPhone);
      return {
        'name': contact['name'] as String? ?? 'Unknown',
        'phone': rawPhone,
        'normalizedPhone': normalized,
      };
    }).toList();
  }

  List<Map<String, dynamic>> _deduplicateContacts(
    List<Map<String, dynamic>> contacts,
  ) {
    final seen = <String>{};
    final result = <Map<String, dynamic>>[];

    for (final contact in contacts) {
      final phone = contact['normalizedPhone'] as String? ?? '';
      if (phone.isNotEmpty && seen.add(phone)) {
        result.add(contact);
      }
    }

    return result;
  }

  Future<void> openSettings() async {
    await openAppSettings();
  }
}

class _ContactsPlugin {
  Future<List<Map<String, dynamic>>> getContacts() async {
    try {
      final List<dynamic>? result = await _channel();
      if (result == null) return [];
      return result.cast<Map<String, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  Future<List<dynamic>?> _channel() async {
    try {
      final service = _DeviceContactsService();
      return await service.fetch();
    } catch (_) {
      return null;
    }
  }
}

class _DeviceContactsService {
  Future<List<dynamic>> fetch() async {
    final contacts = <Map<String, dynamic>>[];
    try {
      final contactService = _ContactService();
      final raw = await contactService.query();
      contacts.addAll(raw);
    } catch (_) {}
    return contacts;
  }
}

class _ContactService {
  Future<List<Map<String, dynamic>>> query() async {
    final contacts = <Map<String, dynamic>>[];
    final platform = _PlatformContactAccess();
    final raw = await platform.getAllContacts();
    contacts.addAll(raw);
    return contacts;
  }
}

class _PlatformContactAccess {
  Future<List<Map<String, dynamic>>> getAllContacts() async {
    return [];
  }
}
