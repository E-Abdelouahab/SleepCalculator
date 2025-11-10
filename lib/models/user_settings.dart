import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../utils/constants.dart';

enum PreferredTheme { system, light, dark }

class UserSettings extends Equatable {
  const UserSettings({
    required this.sleepLatencyMinutes,
    required this.sleepCycleMinutes,
    required this.use24hFormat,
    required this.preferredTheme,
    required this.localeCode,
    required this.preferredWakeWindowMinutes,
  });

  factory UserSettings.defaults() {
    return const UserSettings(
      sleepLatencyMinutes: AppConstants.defaultSleepLatencyMinutes,
      sleepCycleMinutes: AppConstants.defaultSleepCycleMinutes,
      use24hFormat: true,
      preferredTheme: PreferredTheme.system,
      localeCode: 'en',
      preferredWakeWindowMinutes: 30,
    );
  }

  final int sleepLatencyMinutes;
  final int sleepCycleMinutes;
  final bool use24hFormat;
  final PreferredTheme preferredTheme;
  final String localeCode;
  final int preferredWakeWindowMinutes;

  ThemeMode get themeMode {
    switch (preferredTheme) {
      case PreferredTheme.system:
        return ThemeMode.system;
      case PreferredTheme.light:
        return ThemeMode.light;
      case PreferredTheme.dark:
        return ThemeMode.dark;
    }
  }

  UserSettings copyWith({
    int? sleepLatencyMinutes,
    int? sleepCycleMinutes,
    bool? use24hFormat,
    PreferredTheme? preferredTheme,
    String? localeCode,
    int? preferredWakeWindowMinutes,
  }) {
    return UserSettings(
      sleepLatencyMinutes: sleepLatencyMinutes ?? this.sleepLatencyMinutes,
      sleepCycleMinutes: sleepCycleMinutes ?? this.sleepCycleMinutes,
      use24hFormat: use24hFormat ?? this.use24hFormat,
      preferredTheme: preferredTheme ?? this.preferredTheme,
      localeCode: localeCode ?? this.localeCode,
      preferredWakeWindowMinutes:
          preferredWakeWindowMinutes ?? this.preferredWakeWindowMinutes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sleepLatencyMinutes': sleepLatencyMinutes,
      'sleepCycleMinutes': sleepCycleMinutes,
      'use24hFormat': use24hFormat,
      'preferredTheme': preferredTheme.name,
      'localeCode': localeCode,
      'preferredWakeWindowMinutes': preferredWakeWindowMinutes,
    };
  }

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    final themeName = json['preferredTheme'] as String?;
    return UserSettings(
      sleepLatencyMinutes:
          json['sleepLatencyMinutes'] as int? ?? AppConstants.defaultSleepLatencyMinutes,
      sleepCycleMinutes:
          json['sleepCycleMinutes'] as int? ?? AppConstants.defaultSleepCycleMinutes,
      use24hFormat: json['use24hFormat'] as bool? ?? true,
      preferredTheme: PreferredTheme.values.firstWhere(
        (theme) => theme.name == themeName,
        orElse: () => PreferredTheme.system,
      ),
      localeCode: json['localeCode'] as String? ?? 'en',
      preferredWakeWindowMinutes:
          json['preferredWakeWindowMinutes'] as int? ?? 30,
    );
  }

  @override
  List<Object?> get props => [
        sleepLatencyMinutes,
        sleepCycleMinutes,
        use24hFormat,
        preferredTheme,
        localeCode,
        preferredWakeWindowMinutes,
      ];
}

