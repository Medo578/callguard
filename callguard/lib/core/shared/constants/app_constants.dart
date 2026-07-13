class AppConstants {
  static const String appName = 'CallGuard';
  static const String appVersion = '1.0.0';
  static bool get isDemo => false;
  
  // Firebase
  static const String firebaseWebApiKey = 'YOUR_WEB_API_KEY';
  static const String firebaseProjectId = 'YOUR_PROJECT_ID';
  static const String firebaseStorageBucket = 'YOUR_STORAGE_BUCKET';
  
  // API
  static const String apiBaseUrl = 'https://api.callguard.app';
  static const int apiTimeoutSeconds = 30;
  
  // Cache
  static const int cacheMaxAgeInDays = 7;
  static const String cacheBoxName = 'callguard_cache';
  static const String contactsBoxName = 'contacts_cache';
  static const String searchBoxName = 'search_cache';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Rate Limiting
  static const int maxReportsPerDay = 50;
  static const int maxSearchesPerMinute = 30;
  
  // Phone Number
  static const String defaultCountryCode = 'US';
  static const int minPhoneNumberLength = 7;
  static const int maxPhoneNumberLength = 15;
  
  // Reputation
  static const int minConfidenceScore = 0;
  static const int maxConfidenceScore = 100;
  static const int minSpamScore = 0;
  static const int maxSpamScore = 100;
  
  // Admin
  static const List<String> adminRoles = ['admin', 'super_admin'];
  
  // Privacy
  static const String privacyPolicyUrl = 'https://callguard.app/privacy';
  static const String termsOfServiceUrl = 'https://callguard.app/terms';
  
  // Feature Flags
  static const bool enableAnonymousMode = true;
  static const bool enableGoogleSignIn = true;
  static const bool enablePhoneAuth = true;
  static const bool enableContactSync = true;
  static const bool enableOfflineMode = true;
  
  // Hive
  static const String hiveEncryptionKey = 'CALLGUARD_HIVE_ENCRYPTION_KEY';
}