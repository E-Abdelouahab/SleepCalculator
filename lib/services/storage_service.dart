import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../models/sleep_session.dart';
import '../models/user_settings.dart';
import '../utils/constants.dart';

class StorageService {
  StorageService({
    required SharedPreferences sharedPreferences,
    required Box<Map> sessionsBox,
  })  : _prefs = sharedPreferences,
        _sessionsBox = sessionsBox;

  final SharedPreferences _prefs;
  final Box<Map> _sessionsBox;
  final _uuid = const Uuid();

  static Future<StorageService> initialize() async {
    await Hive.initFlutter();
    final prefs = await SharedPreferences.getInstance();
    final sessionsBox =
        await Hive.openBox<Map>(AppConstants.sleepSessionsBox);
    return StorageService(
      sharedPreferences: prefs,
      sessionsBox: sessionsBox,
    );
  }

  Future<UserSettings> loadSettings() async {
    final settingsJson = _prefs.getString(AppConstants.settingsKey);
    if (settingsJson == null) {
      return UserSettings.defaults();
    }
    try {
      final decoded = jsonDecode(settingsJson) as Map<String, dynamic>;
      return UserSettings.fromJson(decoded);
    } catch (error, stackTrace) {
      debugPrint('Failed to parse settings: $error\n$stackTrace');
      return UserSettings.defaults();
    }
  }

  Future<void> saveSettings(UserSettings settings) async {
    await _prefs.setString(
      AppConstants.settingsKey,
      jsonEncode(settings.toJson()),
    );
  }

  Future<SleepSession> saveSession(SleepSession session) async {
    final id = session.id.isEmpty ? _uuid.v4() : session.id;
    final entry = session.copyWith(id: id, createdAt: DateTime.now());
    await _sessionsBox.put(id, entry.toJson());
    return entry;
  }

  Future<void> deleteSession(String id) async {
    await _sessionsBox.delete(id);
  }

  List<SleepSession> loadSessions() {
    return _sessionsBox.values
        .map((raw) => SleepSession.fromJson(Map<String, dynamic>.from(raw)))
        .toList()
      ..sort((a, b) => b.bedTime.compareTo(a.bedTime));
  }
}

