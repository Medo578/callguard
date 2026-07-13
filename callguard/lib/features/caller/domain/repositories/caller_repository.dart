import 'package:callguard/features/caller/domain/entities/caller_info_entity.dart';

abstract class CallerRepository {
  Future<CallerInfoEntity?> getCallerInfo(String phoneNumber);
  Future<void> reportCaller(String phoneNumber, String category, String? note);
  Future<void> addToBlockList(String phoneNumber);
  Future<bool> isBlocked(String phoneNumber);
  Future<List<String>> getBlockedList();
}
