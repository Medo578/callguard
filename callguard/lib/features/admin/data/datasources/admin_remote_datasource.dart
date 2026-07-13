import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:callguard/core/shared/exceptions/app_exception.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/features/admin/data/models/admin_stats_model.dart';
import 'package:callguard/features/admin/data/models/reported_number_model.dart';
import 'package:callguard/features/profile/data/models/profile_model.dart';

class AdminRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  AdminRemoteDataSource(this._firestore, this._auth);

  Future<void> _verifyAdmin() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw AuthException('Authentication required');
    }
    final doc = await _firestore.collection('users').doc(user.uid).get();
    final role = doc.data()?['role'] as String?;
    if (role == null || !AppConstants.adminRoles.contains(role)) {
      throw PermissionException('Admin privileges required');
    }
  }

  Future<AdminStatsModel> fetchStats() async {
    await _verifyAdmin();
    try {
      final doc = await _firestore.collection('admin').doc('stats').get();
      if (!doc.exists) {
        return AdminStatsModel(lastUpdated: DateTime.now());
      }
      return AdminStatsModel.fromFirestore(doc.data()!);
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to fetch stats', statusCode: int.tryParse(e.code));
    }
  }

  Future<List<ReportedNumberModel>> fetchReportedNumbers({
    required int page,
    required int limit,
    String? sortBy,
    String? filter,
  }) async {
    await _verifyAdmin();
    try {
      Query query = _firestore.collection('reported_numbers')
          .orderBy(sortBy ?? 'lastReportedAt', descending: true);

      if (filter != null && filter.isNotEmpty) {
        query = query.where('displayName', isGreaterThanOrEqualTo: filter)
            .where('displayName', isLessThanOrEqualTo: '$filter\uf8ff');
      }

      final snapshot = await query
          .limit(limit)
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return ReportedNumberModel.fromFirestore(data, doc.id);
      }).toList();
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to fetch reported numbers', statusCode: int.tryParse(e.code));
    }
  }

  Future<ProfileModel?> fetchUserByUid(String uid) async {
    await _verifyAdmin();
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists) return null;
      return ProfileModel.fromFirestore(doc.data()!, doc.id);
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to fetch user', statusCode: int.tryParse(e.code));
    }
  }

  Future<void> blockNumber(String phoneNumber) async {
    await _verifyAdmin();
    try {
      await _firestore.collection('reported_numbers').doc(phoneNumber).update({
        'isBlocked': true,
        'blockedAt': FieldValue.serverTimestamp(),
        'blockedBy': _auth.currentUser!.uid,
      });
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to block number', statusCode: int.tryParse(e.code));
    }
  }

  Future<void> unblockNumber(String phoneNumber) async {
    await _verifyAdmin();
    try {
      await _firestore.collection('reported_numbers').doc(phoneNumber).update({
        'isBlocked': false,
        'blockedAt': null,
      });
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to unblock number', statusCode: int.tryParse(e.code));
    }
  }

  Future<void> verifyNumber(String phoneNumber) async {
    await _verifyAdmin();
    try {
      await _firestore.collection('reported_numbers').doc(phoneNumber).update({
        'isVerified': true,
        'verifiedAt': FieldValue.serverTimestamp(),
        'verifiedBy': _auth.currentUser!.uid,
      });
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to verify number', statusCode: int.tryParse(e.code));
    }
  }

  Future<void> deleteReport(String reportId) async {
    await _verifyAdmin();
    try {
      await _firestore.collection('reports').doc(reportId).delete();
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to delete report', statusCode: int.tryParse(e.code));
    }
  }

  Future<void> banUser(String uid) async {
    await _verifyAdmin();
    try {
      await _firestore.collection('users').doc(uid).update({
        'isBanned': true,
        'bannedAt': FieldValue.serverTimestamp(),
        'bannedBy': _auth.currentUser!.uid,
      });
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to ban user', statusCode: int.tryParse(e.code));
    }
  }

  Future<List<Map<String, dynamic>>> fetchActivityLogs({
    required int page,
    required int limit,
  }) async {
    await _verifyAdmin();
    try {
      final snapshot = await _firestore.collection('admin_logs')
          .orderBy('createdAt', descending: true)
          .limit(limit)
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to fetch activity logs', statusCode: int.tryParse(e.code));
    }
  }
}
