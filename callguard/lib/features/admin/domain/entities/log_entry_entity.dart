class LogEntryEntity {
  final String id;
  final String action;
  final String? adminUid;
  final String? targetUid;
  final String? details;
  final DateTime createdAt;

  const LogEntryEntity({
    required this.id,
    required this.action,
    this.adminUid,
    this.targetUid,
    this.details,
    required this.createdAt,
  });
}
