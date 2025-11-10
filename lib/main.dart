import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';
import 'models/user_settings.dart';
import 'providers/settings_provider.dart';
import 'providers/sleep_provider.dart';
import 'screens/calculator_screen.dart';
import 'screens/education_screen.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/nap_screen.dart';
import 'screens/results_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/statistics_screen.dart';
import 'services/alarm_service.dart';
import 'services/notification_service.dart';
import 'services/sleep_calculator_service.dart';
import 'services/storage_service.dart';
import 'utils/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storageService = await StorageService.initialize();
  final notificationService = NotificationService();
  await notificationService.initialize();
  final initialSettings = await storageService.loadSettings();
  final calculatorService = SleepCalculatorService();
  final alarmService = AlarmService(notificationService);

  runApp(
    SleepCalculatorApp(
      storageService: storageService,
      notificationService: notificationService,
      calculatorService: calculatorService,
      alarmService: alarmService,
      initialSettings: initialSettings,
    ),
  );
}

class SleepCalculatorApp extends StatelessWidget {
  const SleepCalculatorApp({
    super.key,
    required this.storageService,
    required this.notificationService,
    required this.calculatorService,
    required this.alarmService,
    required this.initialSettings,
  });

  final StorageService storageService;
  final NotificationService notificationService;
  final SleepCalculatorService calculatorService;
  final AlarmService alarmService;
  final UserSettings initialSettings;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsProvider>(
          create: (_) => SettingsProvider(
            storageService: storageService,
            initialSettings: initialSettings,
          ),
        ),
        ChangeNotifierProxyProvider<SettingsProvider, SleepProvider>(
          create: (_) => SleepProvider(
            calculatorService: calculatorService,
            storageService: storageService,
            alarmService: alarmService,
            initialSettings: initialSettings,
          ),
          update: (_, settingsProvider, sleepProvider) {
            sleepProvider?.updateSettings(settingsProvider.settings);
            return sleepProvider!;
          },
        ),
      ],
      child: const _SleepApp(),
    );
  }
}

class _SleepApp extends StatelessWidget {
  const _SleepApp();

  Locale _localeFromCode(String code) {
    final segments = code.split('_');
    if (segments.length == 1) {
      return Locale(code);
    }
    return Locale(segments.first, segments.sublist(1).join('_'));
  }

  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.watch<SettingsProvider>();
    final settings = settingsProvider.settings;

    return MaterialApp(
      title: 'Sleep Calculator',
      theme: SleepTheme.light(),
      darkTheme: SleepTheme.dark(),
      themeMode: settingsProvider.themeMode,
      locale: _localeFromCode(settings.localeCode),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('fr'),
      ],
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => const HomeScreen(),
            );
          case '/calculator':
            final mode =
                settings.arguments as HomeAction? ?? HomeAction.sleepNow;
            return MaterialPageRoute(
              builder: (_) => CalculatorScreen(mode: mode),
            );
          case '/results':
            return MaterialPageRoute(
              builder: (_) => const ResultsScreen(),
            );
          case '/history':
            return MaterialPageRoute(
              builder: (_) => const HistoryScreen(),
            );
          case '/statistics':
            return MaterialPageRoute(
              builder: (_) => const StatisticsScreen(),
            );
          case '/settings':
            return MaterialPageRoute(
              builder: (_) => const SettingsScreen(),
            );
          case '/education':
            return MaterialPageRoute(
              builder: (_) => const EducationScreen(),
            );
          case '/nap':
            return MaterialPageRoute(
              builder: (_) => const NapScreen(),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const HomeScreen(),
            );
        }
      },
      initialRoute: '/',
    );
  }
}

