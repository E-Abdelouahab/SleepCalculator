import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep Calculator'**
  String get appTitle;

  /// No description provided for @sleepNowAction.
  ///
  /// In en, this message translates to:
  /// **'I\'m going to bed now'**
  String get sleepNowAction;

  /// No description provided for @sleepNowDescription.
  ///
  /// In en, this message translates to:
  /// **'Find the best wake-up times starting now.'**
  String get sleepNowDescription;

  /// No description provided for @wakeAtAction.
  ///
  /// In en, this message translates to:
  /// **'I want to wake up at...'**
  String get wakeAtAction;

  /// No description provided for @wakeAtDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a wake-up time to get bed suggestions.'**
  String get wakeAtDescription;

  /// No description provided for @napAction.
  ///
  /// In en, this message translates to:
  /// **'Need a nap?'**
  String get napAction;

  /// No description provided for @napDescription.
  ///
  /// In en, this message translates to:
  /// **'Discover optimal nap durations.'**
  String get napDescription;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Sleep Academy'**
  String get education;

  /// No description provided for @recommendedTimes.
  ///
  /// In en, this message translates to:
  /// **'Recommended times'**
  String get recommendedTimes;

  /// No description provided for @createAlarm.
  ///
  /// In en, this message translates to:
  /// **'Create alarm'**
  String get createAlarm;

  /// No description provided for @totalSleep.
  ///
  /// In en, this message translates to:
  /// **'Total sleep'**
  String get totalSleep;

  /// No description provided for @recalculate.
  ///
  /// In en, this message translates to:
  /// **'Recalculate'**
  String get recalculate;

  /// No description provided for @noHistory.
  ///
  /// In en, this message translates to:
  /// **'No sleep sessions yet. Start tracking tonight.'**
  String get noHistory;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get quality;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @powerNap.
  ///
  /// In en, this message translates to:
  /// **'Power Nap'**
  String get powerNap;

  /// No description provided for @fullCycle.
  ///
  /// In en, this message translates to:
  /// **'Full Cycle'**
  String get fullCycle;

  /// No description provided for @napTimer.
  ///
  /// In en, this message translates to:
  /// **'Nap Timer'**
  String get napTimer;

  /// No description provided for @bedtimeReminder.
  ///
  /// In en, this message translates to:
  /// **'Bedtime reminder'**
  String get bedtimeReminder;

  /// No description provided for @wakeUp.
  ///
  /// In en, this message translates to:
  /// **'Wake up'**
  String get wakeUp;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @sleepLatency.
  ///
  /// In en, this message translates to:
  /// **'Time to fall asleep'**
  String get sleepLatency;

  /// No description provided for @sleepCycle.
  ///
  /// In en, this message translates to:
  /// **'Sleep cycle length'**
  String get sleepCycle;

  /// No description provided for @timeFormat.
  ///
  /// In en, this message translates to:
  /// **'Time format'**
  String get timeFormat;

  /// No description provided for @format12h.
  ///
  /// In en, this message translates to:
  /// **'12-hour'**
  String get format12h;

  /// No description provided for @format24h.
  ///
  /// In en, this message translates to:
  /// **'24-hour'**
  String get format24h;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get languageFrench;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @calculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get calculator;

  /// No description provided for @napCalculator.
  ///
  /// In en, this message translates to:
  /// **'Nap Calculator'**
  String get napCalculator;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select time'**
  String get selectTime;

  /// No description provided for @referenceTime.
  ///
  /// In en, this message translates to:
  /// **'Reference time'**
  String get referenceTime;

  /// No description provided for @optimalChoice.
  ///
  /// In en, this message translates to:
  /// **'Optimal choice'**
  String get optimalChoice;

  /// No description provided for @wakeWindow.
  ///
  /// In en, this message translates to:
  /// **'Smart wake window'**
  String get wakeWindow;

  /// No description provided for @bedtimeTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep better every day'**
  String get bedtimeTipsTitle;

  /// No description provided for @bedtimeTipsDescription.
  ///
  /// In en, this message translates to:
  /// **'Explore tips, myths, and facts about healthy sleep.'**
  String get bedtimeTipsDescription;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// Snackbar message shown when a wake alarm is scheduled.
  ///
  /// In en, this message translates to:
  /// **'Alarm set for {time}.'**
  String alarmScheduled(String time);

  /// Snackbar message shown when a bedtime reminder is scheduled.
  ///
  /// In en, this message translates to:
  /// **'Bedtime reminder scheduled for {time}.'**
  String bedtimeReminderScheduled(String time);

  /// Snackbar message shown when scheduling a notification fails.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t schedule the notification. Check your permissions and try again.'**
  String get notificationSchedulingFailed;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {0 hours} =1 {1 hour} other {{count} hours}}'**
  String hours(num count);

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {0 minutes} =1 {1 minute} other {{count} minutes}}'**
  String minutes(num count);

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @bedtime.
  ///
  /// In en, this message translates to:
  /// **'Bedtime'**
  String get bedtime;

  /// No description provided for @wakeTime.
  ///
  /// In en, this message translates to:
  /// **'Wake time'**
  String get wakeTime;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
