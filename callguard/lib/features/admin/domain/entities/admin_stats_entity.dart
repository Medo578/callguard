class AdminStatsEntity {
  final int totalUsers;
  final int totalReports;
  final int totalSpamNumbers;
  final int totalBusinessProfiles;
  final int reportsToday;
  final int activeUsersToday;
  final DateTime lastUpdated;

  const AdminStatsEntity({
    this.totalUsers = 0,
    this.totalReports = 0,
    this.totalSpamNumbers = 0,
    this.totalBusinessProfiles = 0,
    this.reportsToday = 0,
    this.activeUsersToday = 0,
    required this.lastUpdated,
  });
}
