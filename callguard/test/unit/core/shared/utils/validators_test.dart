import 'package:flutter_test/flutter_test.dart';
import 'package:callguard/core/shared/utils/validators.dart';

void main() {
  group('Validators.phone()', () {
    test('returns required message for null', () {
      expect(Validators.phone(null), 'Phone number is required');
    });

    test('returns required message for empty string', () {
      expect(Validators.phone(''), 'Phone number is required');
    });

    test('returns too short message for < 7 digits', () {
      expect(Validators.phone('123'), 'Phone number is too short');
    });

    test('returns too long message for > 15 digits', () {
      expect(Validators.phone('1234567890123456'), 'Phone number is too long');
    });

    test('returns null for valid 10-digit number', () {
      expect(Validators.phone('2125551234'), isNull);
    });

    test('returns null for valid number with formatting', () {
      expect(Validators.phone('(212) 555-1234'), isNull);
    });

    test('returns null for valid international number', () {
      expect(Validators.phone('+447911123456'), isNull);
    });

    test('returns null for valid number with dots', () => expect(Validators.phone('212.555.1234'), isNull));
  });

  group('Validators.email()', () {
    test('returns null for null input', () {
      expect(Validators.email(null), isNull);
    });

    test('returns null for empty input', () {
      expect(Validators.email(''), isNull);
    });

    test('returns null for valid email', () {
      expect(Validators.email('user@example.com'), isNull);
    });

    test('returns error for email without @', () {
      expect(Validators.email('userexample.com'), 'Invalid email address');
    });

    test('returns error for email without domain', () {
      expect(Validators.email('user@'), 'Invalid email address');
    });

    test('returns error for email without TLD', () => expect(Validators.email('user@example'), 'Invalid email address'));

    test('returns null for email with subdomain', () {
      expect(Validators.email('user@sub.example.com'), isNull);
    });

    test('returns null for email with plus tag', () => expect(Validators.email('user+tag@example.com'), isNull));
  });

  group('Validators.required()', () {
    test('returns required message for null', () {
      expect(Validators.required(null), 'This field is required');
    });

    test('returns required message for empty string', () {
      expect(Validators.required(''), 'This field is required');
    });

    test('returns required message for whitespace-only string', () {
      expect(Validators.required('   '), 'This field is required');
    });

    test('returns null for non-empty string', () {
      expect(Validators.required('hello'), isNull);
    });

    test('uses custom field name', () {
      expect(Validators.required('', 'Email'), 'Email is required');
    });
  });

  group('Validators.otp()', () {
    test('returns required message for null', () {
      expect(Validators.otp(null), 'OTP is required');
    });

    test('returns required message for empty string', () {
      expect(Validators.otp(''), 'OTP is required');
    });

    test('returns must be 6 digits for short input', () {
      expect(Validators.otp('12345'), 'OTP must be 6 digits');
    });

    test('returns must be 6 digits for long input', () {
      expect(Validators.otp('1234567'), 'OTP must be 6 digits');
    });

    test('returns digits only message for non-digit input', () {
      expect(Validators.otp('12345a'), 'OTP must contain only digits');
    });

    test('returns null for valid 6-digit OTP', () {
      expect(Validators.otp('123456'), isNull);
    });
  });

  group('Validators.displayName()', () {
    test('returns required for null', () => expect(Validators.displayName(null), 'Display name is required'));

    test('returns required for empty', () => expect(Validators.displayName(''), 'Display name is required'));

    test('returns too short for single char', () {
      expect(Validators.displayName('A'), 'Display name must be at least 2 characters');
    });

    test('returns too long for > 50 chars', () {
      expect(Validators.displayName('A' * 51), 'Display name must be at most 50 characters');
    });

    test('returns null for valid name', () => expect(Validators.displayName('John Doe'), isNull));
  });

  group('Validators.minLength()', () {
    test('returns error when value is too short', () {
      expect(Validators.minLength('ab', 3, 'Username'), 'Username must be at least 3 characters');
    });

    test('returns null when value meets minimum', () {
      expect(Validators.minLength('abcd', 3), isNull);
    });
  });

  group('Validators.maxLength()', () {
    test('returns error when value exceeds max', () {
      expect(Validators.maxLength('abcdef', 3, 'Username'), 'Username must be at most 3 characters');
    });

    test('returns null when value within max', () => expect(Validators.maxLength('abc', 3), isNull));
  });
}
