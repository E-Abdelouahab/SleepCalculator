// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Calculateur de sommeil';

  @override
  String get sleepNowAction => 'Je vais dormir maintenant';

  @override
  String get sleepNowDescription =>
      'Découvrez les meilleurs horaires de réveil dès maintenant.';

  @override
  String get wakeAtAction => 'Je veux me réveiller à...';

  @override
  String get wakeAtDescription =>
      'Choisissez une heure de réveil pour obtenir des conseils de coucher.';

  @override
  String get napAction => 'Besoin d\'une sieste ?';

  @override
  String get napDescription => 'Découvrez les durées de sieste optimales.';

  @override
  String get history => 'Historique';

  @override
  String get statistics => 'Statistiques';

  @override
  String get settings => 'Paramètres';

  @override
  String get education => 'Académie du sommeil';

  @override
  String get recommendedTimes => 'Heures recommandées';

  @override
  String get createAlarm => 'Créer une alarme';

  @override
  String get totalSleep => 'Sommeil total';

  @override
  String get recalculate => 'Recalculer';

  @override
  String get noHistory =>
      'Pas encore de sessions de sommeil. Commencez le suivi dès ce soir.';

  @override
  String get quality => 'Qualité';

  @override
  String get notes => 'Notes';

  @override
  String get streak => 'Série';

  @override
  String get days => 'jours';

  @override
  String get powerNap => 'Sieste éclair';

  @override
  String get fullCycle => 'Cycle complet';

  @override
  String get napTimer => 'Timer de sieste';

  @override
  String get bedtimeReminder => 'Rappel de coucher';

  @override
  String get wakeUp => 'Réveil';

  @override
  String get theme => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get sleepLatency => 'Temps d\'endormissement';

  @override
  String get sleepCycle => 'Durée d\'un cycle';

  @override
  String get timeFormat => 'Format horaire';

  @override
  String get format12h => '12 heures';

  @override
  String get format24h => '24 heures';

  @override
  String get language => 'Langue';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageFrench => 'Français';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

  @override
  String get calculator => 'Calculateur';

  @override
  String get napCalculator => 'Calculateur de sieste';

  @override
  String get selectTime => 'Sélectionner l\'heure';

  @override
  String get referenceTime => 'Heure de référence';

  @override
  String get optimalChoice => 'Option optimale';

  @override
  String get wakeWindow => 'Fenêtre de réveil intelligent';

  @override
  String get bedtimeTipsTitle => 'Mieux dormir chaque jour';

  @override
  String get bedtimeTipsDescription =>
      'Découvrez conseils, mythes et faits sur un sommeil sain.';

  @override
  String get goodMorning => 'Bonjour';

  @override
  String get goodEvening => 'Bonsoir';

  @override
  String get goodAfternoon => 'Bon après-midi';

  @override
  String alarmScheduled(String time) {
    return 'Alarme programmée pour $time.';
  }

  @override
  String bedtimeReminderScheduled(String time) {
    return 'Rappel de coucher prévu pour $time.';
  }

  @override
  String get notificationSchedulingFailed =>
      'Impossible de programmer la notification. Vérifiez vos autorisations puis réessayez.';

  @override
  String hours(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      one: '1 heure',
      zero: '0 heure',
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
      zero: '0 minute',
    );
    return '$_temp0';
  }

  @override
  String get remaining => 'Restant';

  @override
  String get bedtime => 'Heure du coucher';

  @override
  String get wakeTime => 'Heure de réveil';
}
