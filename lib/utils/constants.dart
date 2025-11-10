class AppConstants {
  const AppConstants._();

  static const int defaultSleepLatencyMinutes = 14;
  static const int minSleepLatencyMinutes = 5;
  static const int maxSleepLatencyMinutes = 30;

  static const int defaultSleepCycleMinutes = 90;
  static const int minSleepCycleMinutes = 80;
  static const int maxSleepCycleMinutes = 110;

  static const int minCycles = 4;
  static const int maxCycles = 6;

  static const int shortNapMinutes = 20;
  static const int longNapMinutes = 90;

  static const String sleepSessionsBox = 'sleep_sessions';
  static const String settingsKey = 'user_settings';
  static const String timezoneDatabaseInitialized = 'tz_initialized';
}
