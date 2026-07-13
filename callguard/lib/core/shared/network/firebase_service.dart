import 'package:firebase/app_check.dart';
import 'package:firebase/crashlytics.dart';
import 'package:firebase/remote_config.dart' as remote_config;
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static late FirebaseApp _firebaseApp;
  static late remote_config.FirebaseRemoteConfig _remoteConfig;
  static late FirebaseMessaging _messaging;
  static late FirebaseAnalytics _analytics;
  static late FirebaseAnalyticsObserver _analyticsObserver;
  static late FirebaseCrashlytics _crashlytics;
  static late FirebaseAppCheck _appCheck;
  
  static Future<void> initialize() async {
    try {
      _firebaseApp = await Firebase.initializeApp();
      
      // Initialize Remote Config
      _remoteConfig = remote_config.FirebaseRemoteConfig.instance;
      await _remoteConfig.setConfigSettings(
        remote_config.RemoteConfigSettings(
          fetchTimeout: const Duration(minutes: 1),
          minimumFetchInterval: const Duration(hours: 1),
        ),
      );
      await _remoteConfig.fetchAndActivate();
      
      // Initialize Messaging
      _messaging = FirebaseMessaging.instance;
      await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      
      // Initialize Analytics
      _analytics = FirebaseAnalytics.instance;
      _analyticsObserver = FirebaseAnalyticsObserver(analytics: _analytics);
      
      // Initialize Crashlytics
      _crashlytics = FirebaseCrashlytics.instance;
      FlutterError.onError = _crashlytics.recordFlutterFatalError;
      
      // Initialize App Check
      _appCheck = FirebaseAppCheck.instance;
      await _appCheck.activate(
        webRecaptchaSiteKey: 'YOUR_RECAPTCHA_SITE_KEY',
        androidProvider: AndroidProvider.debug,
        appleProvider: AppleProvider.debug,
      );
      
      if (kDebugMode) {
        await _crashlytics.setCrashlyticsCollectionEnabled(false);
        await _analytics.setAnalyticsCollectionEnabled(false);
      } else {
        await _crashlytics.setCrashlyticsCollectionEnabled(true);
        await _analytics.setAnalyticsCollectionEnabled(true);
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Firebase initialization error: $e');
        print('Stack trace: $stackTrace');
      }
      rethrow;
    }
  }
  
  static remote_config.FirebaseRemoteConfig get remoteConfig => _remoteConfig;
  static FirebaseMessaging get messaging => _messaging;
  static FirebaseAnalytics get analytics => _analytics;
  static FirebaseAnalyticsObserver get analyticsObserver => _analyticsObserver;
  static FirebaseCrashlytics get crashlytics => _crashlytics;
  static FirebaseAppCheck get appCheck => _appCheck;
  static FirebaseApp get firebaseApp => _firebaseApp;
  
  static Future<String?> getFCMToken() async {
    try {
      return await _messaging.getToken();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting FCM token: $e');
      }
      return null;
    }
  }
  
  static Future<void> setUserIdentifier(String? userId) async {
    await _analytics.setUserId(id: userId);
    await _crashlytics.setUserIdentifier(userId);
  }
  
  static Future<void> logEvent({
    required String name,
    Map<String, dynamic>? parameters,
  }) async {
    await _analytics.logEvent(
      name: name,
      parameters: parameters,
    );
  }
  
  static Future<void> logScreenView(String screenName) async {
    await _analytics.logScreenView(
      screenName: screenName,
      screenClassOverride: screenName,
    );
  }
  
  static Future<void> setUserProperty({
    required String name,
    required String value,
  }) async {
    await _analytics.setUserProperty(name: name, value: value);
  }
  
  static Future<void> recordError(dynamic exception, StackTrace stackTrace, {
    bool fatal = false,
  }) async {
    await _crashlytics.recordError(
      exception,
      stackTrace,
      fatal: fatal,
    );
  }
}