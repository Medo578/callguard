class ReportEntity {
  final String id;
  final String phoneNumber;
  final String category;
  final String? description;
  final String reporterId;
  final DateTime createdAt;

  const ReportEntity({
    required this.id,
    required this.phoneNumber,
    required this.category,
    this.description,
    required this.reporterId,
    required this.createdAt,
  });
}
