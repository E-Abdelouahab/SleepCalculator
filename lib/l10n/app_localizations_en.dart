// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sleep Calculator';

  @override
  String get sleepNowAction => 'I\'m going to bed now';

  @override
  String get sleepNowDescription => 'Find the best wake-up times starting now.';

  @override
  String get wakeAtAction => 'I want to wake up at...';

  @override
  String get wakeAtDescription =>
      'Choose a wake-up time to get bed suggestions.';

  @override
  String get napAction => 'Need a nap?';

  @override
  String get napDescription => 'Discover optimal nap durations.';

  @override
  String get history => 'History';

  @override
  String get statistics => 'Statistics';

  @override
  String get settings => 'Settings';

  @override
  String get education => 'Sleep Academy';

  @override
  String get recommendedTimes => 'Recommended times';

  @override
  String get createAlarm => 'Create alarm';

  @override
  String get totalSleep => 'Total sleep';

  @override
  String get recalculate => 'Recalculate';

  @override
  String get noHistory => 'No sleep sessions yet. Start tracking tonight.';

  @override
  String get quality => 'Quality';

  @override
  String get notes => 'Notes';

  @override
  String get streak => 'Streak';

  @override
  String get days => 'days';

  @override
  String get powerNap => 'Power Nap';

  @override
  String get fullCycle => 'Full Cycle';

  @override
  String get napTimer => 'Nap Timer';

  @override
  String get bedtimeReminder => 'Bedtime reminder';

  @override
  String get wakeUp => 'Wake up';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get sleepLatency => 'Time to fall asleep';

  @override
  String get sleepCycle => 'Sleep cycle length';

  @override
  String get timeFormat => 'Time format';

  @override
  String get format12h => '12-hour';

  @override
  String get format24h => '24-hour';

  @override
  String get language => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'French';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get calculator => 'Calculator';

  @override
  String get napCalculator => 'Nap Calculator';

  @override
  String get selectTime => 'Select time';

  @override
  String get referenceTime => 'Reference time';

  @override
  String get optimalChoice => 'Optimal choice';

  @override
  String get wakeWindow => 'Smart wake window';

  @override
  String get bedtimeTipsTitle => 'Sleep better every day';

  @override
  String get bedtimeTipsDescription =>
      'Explore tips, myths, and facts about healthy sleep.';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String alarmScheduled(String time) {
    return 'Alarm set for $time.';
  }

  @override
  String bedtimeReminderScheduled(String time) {
    return 'Bedtime reminder scheduled for $time.';
  }

  @override
  String get notificationSchedulingFailed =>
      'We couldn\'t schedule the notification. Check your permissions and try again.';

  @override
  String hours(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
      zero: '0 hours',
    );
    return '$_temp0';
  }

  @override
  String minutes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
      zero: '0 minutes',
    );
    return '$_temp0';
  }

  @override
  String get remaining => 'Remaining';

  @override
  String get bedtime => 'Bedtime';

  @override
  String get wakeTime => 'Wake time';
}
