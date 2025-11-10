import 'dart:math';

import '../models/sleep_cycle.dart';
import '../models/user_settings.dart';
import '../utils/constants.dart';

enum SleepCalculationMode { sleepNow, wakeAt }

class SleepCalculationResult {
  const SleepCalculationResult({
    required this.referenceTime,
    required this.mode,
    required this.options,
  });

  final DateTime referenceTime;
  final SleepCalculationMode mode;
  final List<SleepCycleOption> options;
}

class SleepCalculatorService {
  const SleepCalculatorService();

  SleepCalculationResult calculateFromBedTime({
    required DateTime bedTime,
    required UserSettings settings,
  }) {
    final options = <SleepCycleOption>[];
    final latency = Duration(minutes: settings.sleepLatencyMinutes);

    for (var cycles = AppConstants.minCycles;
        cycles <= AppConstants.maxCycles;
        cycles++) {
      final sleepDuration = Duration(minutes: settings.sleepCycleMinutes * cycles);
      final wakeTime = bedTime.add(latency).add(sleepDuration);
      options.add(
        SleepCycleOption(
          targetTime: wakeTime,
          cycles: cycles,
          totalDuration: sleepDuration,
          isOptimal: cycles == AppConstants.maxCycles,
        ),
      );
    }

    return SleepCalculationResult(
      referenceTime: bedTime,
      mode: SleepCalculationMode.sleepNow,
      options: options,
    );
  }

  SleepCalculationResult calculateFromWakeTime({
    required DateTime wakeTime,
    required UserSettings settings,
  }) {
    final options = <SleepCycleOption>[];
    final latency = Duration(minutes: settings.sleepLatencyMinutes);

    for (var cycles = AppConstants.minCycles;
        cycles <= AppConstants.maxCycles;
        cycles++) {
      final sleepDuration = Duration(minutes: settings.sleepCycleMinutes * cycles);
      final bedTime = wakeTime.subtract(latency).subtract(sleepDuration);
      options.add(
        SleepCycleOption(
          targetTime: bedTime,
          cycles: cycles,
          totalDuration: sleepDuration,
          isOptimal: cycles == AppConstants.maxCycles,
        ),
      );
    }

    return SleepCalculationResult(
      referenceTime: wakeTime,
      mode: SleepCalculationMode.wakeAt,
      options: options,
    );
  }

  List<NapSuggestion> napSuggestions(UserSettings settings) {
    return [
      const NapSuggestion(
        duration: Duration(minutes: AppConstants.shortNapMinutes),
        description: 'Power Nap',
      ),
      NapSuggestion(
        duration: Duration(minutes: max(
          AppConstants.shortNapMinutes,
          settings.sleepCycleMinutes ~/ 2,
        )),
        description: 'Recharge',
      ),
      NapSuggestion(
        duration: Duration(minutes: settings.sleepCycleMinutes),
        description: 'Full Cycle',
      ),
    ];
  }

  Duration totalSleepForCycles(int cycles, int cycleMinutes) {
    return Duration(minutes: cycles * cycleMinutes);
  }

  int estimateCyclesFromDuration(Duration duration, int cycleMinutes) {
    return max(1, (duration.inMinutes / cycleMinutes).round());
  }
}

