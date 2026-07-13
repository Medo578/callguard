class ContactEntity {
  final String id;
  final String name;
  final String normalizedPhoneNumber;
  final String? photoUrl;
  final bool isSynced;
  final DateTime lastUpdated;

  const ContactEntity({
    required this.id,
    required this.name,
    required this.normalizedPhoneNumber,
    this.photoUrl,
    this.isSynced = false,
    required this.lastUpdated,
  });

  ContactEntity copyWith({
    String? id,
    String? name,
    String? normalizedPhoneNumber,
    String? photoUrl,
    bool? isSynced,
    DateTime? lastUpdated,
  }) {
    return ContactEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      normalizedPhoneNumber: normalizedPhoneNumber ?? this.normalizedPhoneNumber,
      photoUrl: photoUrl ?? this.photoUrl,
      isSynced: isSynced ?? this.isSynced,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'normalizedPhoneNumber': normalizedPhoneNumber,
      'photoUrl': photoUrl,
      'isSynced': isSynced,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory ContactEntity.fromMap(Map<String, dynamic> map) {
    return ContactEntity(
      id: map['id'] as String,
      name: map['name'] as String,
      normalizedPhoneNumber: map['normalizedPhoneNumber'] as String,
      photoUrl: map['photoUrl'] as String?,
      isSynced: map['isSynced'] as bool? ?? false,
      lastUpdated: DateTime.parse(map['lastUpdated'] as String),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContactEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'ContactEntity(id: $id, name: $name, phone: $normalizedPhoneNumber)';
  }
}
