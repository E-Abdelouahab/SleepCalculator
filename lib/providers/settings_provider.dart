import 'package:flutter/material.dart';

import '../models/user_settings.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider({
    required StorageService storageService,
    required UserSettings initialSettings,
  })  : _storageService = storageService,
        _settings = initialSettings;

  final StorageService _storageService;
  UserSettings _settings;

  UserSettings get settings => _settings;

  ThemeMode get themeMode => _settings.themeMode;

  Future<void> update({
    int? sleepLatencyMinutes,
    int? sleepCycleMinutes,
    bool? use24hFormat,
    PreferredTheme? theme,
    String? localeCode,
    int? preferredWakeWindowMinutes,
  }) async {
    _settings = _settings.copyWith(
      sleepLatencyMinutes: sleepLatencyMinutes,
      sleepCycleMinutes: sleepCycleMinutes,
      use24hFormat: use24hFormat,
      preferredTheme: theme,
      localeCode: localeCode,
      preferredWakeWindowMinutes: preferredWakeWindowMinutes,
    );
    await _storageService.saveSettings(_settings);
    notifyListeners();
  }
}

