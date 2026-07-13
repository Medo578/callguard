class UserEntity {
  final String uid;
  final String? phoneNumber;
  final String? displayName;
  final String? photoUrl;
  final String? email;
  final DateTime createdAt;
  final DateTime lastLoginAt;
  final bool isAnonymous;
  final bool isAdmin;

  const UserEntity({
    required this.uid,
    this.phoneNumber,
    this.displayName,
    this.photoUrl,
    this.email,
    required this.createdAt,
    required this.lastLoginAt,
    this.isAnonymous = false,
    this.isAdmin = false,
  });
}
