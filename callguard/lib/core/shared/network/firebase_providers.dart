import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  throw UnsupportedError('Firebase is not initialized (demo mode)');
});

final firebaseFirestoreProvider = Provider<FirebaseFirestore>((ref) {
  throw UnsupportedError('Firebase is not initialized (demo mode)');
});

final firebaseStorageProvider = Provider<FirebaseStorage>((ref) {
  throw UnsupportedError('Firebase is not initialized (demo mode)');
});

final firebaseRemoteConfigProvider = Provider<FirebaseRemoteConfig>((ref) {
  throw UnsupportedError('Firebase is not initialized (demo mode)');
});

final firebaseMessagingProvider = Provider<FirebaseMessaging>((ref) {
  throw UnsupportedError('Firebase is not initialized (demo mode)');
});

final firebaseCrashlyticsProvider = Provider<FirebaseCrashlytics>((ref) {
  throw UnsupportedError('Firebase is not initialized (demo mode)');
});

final firebaseAnalyticsProvider = Provider<FirebaseAnalytics>((ref) {
  throw UnsupportedError('Firebase is not initialized (demo mode)');
});

final firebaseAppCheckProvider = Provider<FirebaseAppCheck>((ref) {
  throw UnsupportedError('Firebase is not initialized (demo mode)');
});
