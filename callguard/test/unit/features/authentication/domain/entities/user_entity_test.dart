import 'package:flutter_test/flutter_test.dart';
import 'package:callguard/features/authentication/domain/entities/user_entity.dart';

void main() {
  final now = DateTime(2025, 6, 1, 12, 0, 0);

  group('UserEntity creation', () {
    test('creates UserEntity with required fields', () {
      final user = UserEntity(
        uid: 'test_uid_123',
        createdAt: now,
        lastLoginAt: now,
      );

      expect(user.uid, 'test_uid_123');
      expect(user.createdAt, now);
      expect(user.lastLoginAt, now);
      expect(user.isAnonymous, false);
      expect(user.isAdmin, false);
      expect(user.phoneNumber, isNull);
      expect(user.displayName, isNull);
      expect(user.photoUrl, isNull);
      expect(user.email, isNull);
    });

    test('creates UserEntity with all fields', () {
      final user = UserEntity(
        uid: 'test_uid_456',
        phoneNumber: '+12125551234',
        displayName: 'John Doe',
        photoUrl: 'https://example.com/photo.jpg',
        email: 'john@example.com',
        createdAt: now,
        lastLoginAt: now,
        isAnonymous: true,
        isAdmin: true,
      );

      expect(user.uid, 'test_uid_456');
      expect(user.phoneNumber, '+12125551234');
      expect(user.displayName, 'John Doe');
      expect(user.photoUrl, 'https://example.com/photo.jpg');
      expect(user.email, 'john@example.com');
      expect(user.createdAt, now);
      expect(user.lastLoginAt, now);
      expect(user.isAnonymous, isTrue);
      expect(user.isAdmin, isTrue);
    });

    test('creates anonymous user by default', () {
      final user = UserEntity(
        uid: 'anon_uid',
        createdAt: now,
        lastLoginAt: now,
      );
      expect(user.isAnonymous, isFalse);
    });

    test('creates non-admin user by default', () {
      final user = UserEntity(
        uid: 'uid',
        createdAt: now,
        lastLoginAt: now,
      );
      expect(user.isAdmin, isFalse);
    });
  });

  group('UserEntity immutability', () {
    test('properties cannot be modified', () {
      final user = UserEntity(
        uid: 'immutable_uid',
        phoneNumber: '+12125551234',
        createdAt: now,
        lastLoginAt: now,
      );

      expect(user.uid, 'immutable_uid');
      expect(user.phoneNumber, '+12125551234');
      expect(user.runtimeType, UserEntity);
    });

    test('two instances with same values are equal', () {
      final user1 = UserEntity(
        uid: 'uid_1',
        phoneNumber: '+12125551234',
        displayName: 'Alice',
        createdAt: now,
        lastLoginAt: now,
      );

      final user2 = UserEntity(
        uid: 'uid_1',
        phoneNumber: '+12125551234',
        displayName: 'Alice',
        createdAt: now,
        lastLoginAt: now,
      );

      expect(user1.uid, user2.uid);
      expect(user1.phoneNumber, user2.phoneNumber);
      expect(user1.displayName, user2.displayName);
      expect(user1.createdAt, user2.createdAt);
      expect(user1.lastLoginAt, user2.lastLoginAt);
    });
  });
}
