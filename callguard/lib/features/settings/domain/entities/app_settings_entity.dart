class AppSettingsEntity {
  final bool isDarkMode;
  final String language;
  final bool enableNotifications;
  final bool enableCallerId;
  final bool autoSyncContacts;
  final bool anonymousMode;
  final String? region;

  const AppSettingsEntity({
    this.isDarkMode = false,
    this.language = 'en',
    this.enableNotifications = true,
    this.enableCallerId = true,
    this.autoSyncContacts = false,
    this.anonymousMode = false,
    this.region,
  });

  AppSettingsEntity copyWith({
    bool? isDarkMode,
    String? language,
    bool? enableNotifications,
    bool? enableCallerId,
    bool? autoSyncContacts,
    bool? anonymousMode,
    String? region,
  }) {
    return AppSettingsEntity(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      language: language ?? this.language,
      enableNotifications: enableNotifications ?? this.enableNotifications,
      enableCallerId: enableCallerId ?? this.enableCallerId,
      autoSyncContacts: autoSyncContacts ?? this.autoSyncContacts,
      anonymousMode: anonymousMode ?? this.anonymousMode,
      region: region ?? this.region,
    );
  }
}
