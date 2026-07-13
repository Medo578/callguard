import 'package:flutter_test/flutter_test.dart';
import 'package:callguard/core/shared/utils/phone_validator.dart';

void main() {
  group('PhoneValidator.normalize()', () {
    test('normalizes US 10-digit number with +1 prefix', () {
      expect(PhoneValidator.normalize('2125551234'), '+12125551234');
    });

    test('normalizes US 10-digit number with dashes', () {
      expect(PhoneValidator.normalize('212-555-1234'), '+12125551234');
    });

    test('normalizes US 10-digit number with spaces and parentheses', () {
      expect(PhoneValidator.normalize('(212) 555-1234'), '+12125551234');
    });

    test('normalizes international number without + prefix', () {
      expect(PhoneValidator.normalize('447911123456'), '+447911123456');
    });

    test('normalizes international number with + prefix', () {
      expect(PhoneValidator.normalize('+447911123456'), '+447911123456');
    });

    test('returns empty string for empty input', () {
      expect(PhoneValidator.normalize(''), '');
    });

    test('returns empty string for input with no digits', () {
      expect(PhoneValidator.normalize('abc-()'), '');
    });
  });

  group('PhoneValidator.isValid()', () {
    test('validates US number', () {
      expect(PhoneValidator.isValid('+12125551234'), isTrue);
    });

    test('validates international number', () {
      expect(PhoneValidator.isValid('+447911123456'), isTrue);
    });

    test('rejects number that is too short', () {
      expect(PhoneValidator.isValid('+12345'), isFalse);
    });

    test('rejects empty string', () {
      expect(PhoneValidator.isValid(''), isFalse);
    });

    test('validates number with formatting', () {
      expect(PhoneValidator.isValid('(212) 555-1234'), isTrue);
    });

    test('rejects letters', () {
      expect(PhoneValidator.isValid('+1abc'), isFalse);
    });
  });

  group('PhoneValidator.formatForDisplay()', () {
    test('formats US number with parentheses', () {
      final formatted = PhoneValidator.formatForDisplay('+12125551234');
      expect(formatted, '+1 (212) 555-1234');
    });

    test('formats US 10-digit number', () {
      final formatted = PhoneValidator.formatForDisplay('2125551234');
      expect(formatted, '+1 (212) 555-1234');
    });

    test('returns normalized number for non-US numbers', () {
      final formatted = PhoneValidator.formatForDisplay('+447911123456');
      expect(formatted, '+447911123456');
    });

    test('returns empty string for empty input', () {
      expect(PhoneValidator.formatForDisplay(''), '');
    });
  });

  group('PhoneValidator helper methods', () {
    test('isLocal returns true for 10-digit number', () {
      expect(PhoneValidator.isLocal('2125551234'), isTrue);
    });

    test('isLocal returns false for international number', () {
      expect(PhoneValidator.isLocal('+12125551234'), isFalse);
    });

    test('isInternational returns true when starts with +', () {
      expect(PhoneValidator.isInternational('+12125551234'), isTrue);
    });

    test('isInternational returns false when no + prefix', () {
      expect(PhoneValidator.isInternational('2125551234'), isFalse);
    });

    test('extractCountryCode returns +1 for US number', () {
      expect(PhoneValidator.extractCountryCode('+12125551234'), '+1');
    });

    test('extractCountryCode returns empty for short numbers', () {
      expect(PhoneValidator.extractCountryCode('+123'), '');
    });

    test('extractLocalNumber extracts local part of US number', () {
      expect(PhoneValidator.extractLocalNumber('+12125551234'), '2125551234');
    });
  });
}
