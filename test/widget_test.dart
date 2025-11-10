// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:sleep_calculator/models/user_settings.dart';
import 'package:sleep_calculator/services/sleep_calculator_service.dart';

void main() {
  final service = SleepCalculatorService();
  final settings = UserSettings.defaults();

  test('calculate wake options from bedtime', () {
    final now = DateTime(2024, 1, 1, 22, 0);
    final result = service.calculateFromBedTime(
      bedTime: now,
      settings: settings,
    );

    expect(result.mode, SleepCalculationMode.sleepNow);
    expect(result.options.length, 3);
    final first = result.options.first;
    expect(first.cycles, 4);
    expect(first.targetTime.hour, 4);
    expect(first.targetTime.minute, 14);
  });

  test('calculate bedtimes from wake time', () {
    final wake = DateTime(2024, 1, 2, 7, 0);
    final result = service.calculateFromWakeTime(
      wakeTime: wake,
      settings: settings,
    );

    expect(result.mode, SleepCalculationMode.wakeAt);
    final optimal = result.options.last;
    expect(optimal.cycles, 6);
    expect(optimal.targetTime.hour, 21);
    expect(optimal.targetTime.minute, 46);
  });
}
