import 'package:callguard/features/spam/domain/entities/report_entity.dart';
import 'package:callguard/features/spam/domain/entities/reputation_entity.dart';

abstract class SpamRepository {
  Future<void> reportNumber(
    String phoneNumber,
    String category,
    String? description,
  );
  Future<ReputationEntity?> getReputation(String phoneNumber);
  Future<List<ReportEntity>> getReportsForNumber(String phoneNumber);
  Future<List<ReputationEntity>> getTopSpamNumbers(int limit);
  List<String> getSpamCategories();
}
