class PhoneValidator {
  const PhoneValidator._();

  static final _phoneRegex = RegExp(r'^\+?[1-9]\d{6,14}$');
  static final _digitsOnly = RegExp(r'\d');

  static String normalize(String phoneNumber) {
    final digits = phoneNumber.replaceAll(_digitsOnly, '');
    if (digits.isEmpty) return '';
    if (digits.length == 10) return '+1$digits';
    if (digits.length > 10 && !phoneNumber.startsWith('+')) {
      return '+$digits';
    }
    if (!phoneNumber.startsWith('+')) {
      return '+$digits';
    }
    return '+$digits';
  }

  static bool isValid(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    return _phoneRegex.hasMatch(normalized);
  }

  static bool isLocal(String phoneNumber) {
    final digits = phoneNumber.replaceAll(_digitsOnly, '');
    return digits.length == 10;
  }

  static bool isInternational(String phoneNumber) {
    return phoneNumber.startsWith('+');
  }

  static String formatForDisplay(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    if (normalized.length == 12 && normalized.startsWith('+1')) {
      final area = normalized.substring(2, 5);
      final prefix = normalized.substring(5, 8);
      final line = normalized.substring(8);
      return '+1 ($area) $prefix-$line';
    }
    return normalized;
  }

  static String extractCountryCode(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    if (normalized.length >= 12) {
      if (normalized.startsWith('+1')) return '+1';
    }
    return '';
  }

  static String extractLocalNumber(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    if (normalized.startsWith('+1') && normalized.length == 12) {
      return normalized.substring(2);
    }
    return normalized.replaceAll(RegExp(r'^\+\d+'), '');
  }
}
