import 'package:flutter/foundation.dart';

import '../models/sleep_cycle.dart';
import '../models/sleep_session.dart';
import '../models/user_settings.dart';
import '../services/alarm_service.dart';
import '../services/sleep_calculator_service.dart';
import '../services/storage_service.dart';

class SleepProvider extends ChangeNotifier {
  SleepProvider({
    required SleepCalculatorService calculatorService,
    required StorageService storageService,
    required AlarmService alarmService,
    required UserSettings initialSettings,
  })  : _calculatorService = calculatorService,
        _storageService = storageService,
        _alarmService = alarmService,
        _settings = initialSettings {
    _sessions = _storageService.loadSessions();
  }

  final SleepCalculatorService _calculatorService;
  final StorageService _storageService;
  final AlarmService _alarmService;

  late List<SleepSession> _sessions;
  SleepCalculationResult? _lastResult;
  UserSettings _settings;

  List<SleepSession> get sessions => List.unmodifiable(_sessions);
  SleepCalculationResult? get lastResult => _lastResult;
  UserSettings get settings => _settings;

  List<NapSuggestion> napSuggestions() {
    return _calculatorService.napSuggestions(_settings);
  }

  void updateSettings(UserSettings settings) {
    _settings = settings;
    notifyListeners();
  }

  Future<void> calculateForBedtime(DateTime bedTime) async {
    _lastResult = _calculatorService.calculateFromBedTime(
      bedTime: bedTime,
      settings: _settings,
    );
    notifyListeners();
  }

  Future<void> calculateForWakeTime(DateTime wakeTime) async {
    _lastResult = _calculatorService.calculateFromWakeTime(
      wakeTime: wakeTime,
      settings: _settings,
    );
    notifyListeners();
  }

  Future<SleepSession> saveSession(SleepSession session) async {
    final stored = await _storageService.saveSession(session);
    _sessions = _storageService.loadSessions();
    notifyListeners();
    return stored;
  }

  Future<void> deleteSession(String id) async {
    await _storageService.deleteSession(id);
    _sessions = _storageService.loadSessions();
    notifyListeners();
  }

  Future<void> scheduleWakeAlarm(SleepCycleOption option) {
    return _alarmService.scheduleWakeAlarm(
      option: option,
      settings: _settings,
    );
  }

  Future<void> scheduleBedtimeReminder(DateTime bedtime) {
    return _alarmService.scheduleBedtimeReminder(
      bedtime: bedtime,
      settings: _settings,
    );
  }

  Map<String, double> sleepDurationsByWeekday() {
    final map = <String, double>{
      for (var i = 1; i <= 7; i++) '$i': 0,
    };
    for (final session in _sessions) {
      final weekday = session.bedTime.weekday;
      final key = weekday.toString();
      final hours = session.totalDuration.inMinutes / 60.0;
      map[key] = (map[key] ?? 0) + hours;
    }
    return map;
  }

  int currentStreak() {
    if (_sessions.isEmpty) return 0;
    _sessions.sort((a, b) => b.wakeTime.compareTo(a.wakeTime));
    var streak = 0;
    DateTime? previousDay;
    for (final session in _sessions) {
      final day = DateTime(
        session.wakeTime.year,
        session.wakeTime.month,
        session.wakeTime.day,
      );
      if (previousDay == null ||
          previousDay.difference(day).inDays == 1 ||
          streak == 0) {
        streak += 1;
        previousDay = day;
      } else {
        break;
      }
    }
    return streak;
  }
}

