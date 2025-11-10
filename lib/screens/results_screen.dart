import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/sleep_cycle.dart';
import '../models/sleep_session.dart';
import '../providers/sleep_provider.dart';
import '../utils/time_helper.dart';
import '../widgets/result_card.dart';
import '../services/sleep_calculator_service.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  Future<void> _createSession(
    BuildContext context,
    SleepProvider provider,
    DateTime reference,
  ) async {
    final result = provider.lastResult;
    if (result == null) return;
    if (result.options.isEmpty) return;

    final optimal = result.options.last;
    final bedTime = result.mode == SleepCalculationMode.sleepNow
        ? reference
        : optimal.targetTime;
    final wakeTime = result.mode == SleepCalculationMode.sleepNow
        ? optimal.targetTime
        : reference;
    final session = SleepSession(
      id: '',
      bedTime: bedTime,
      wakeTime: wakeTime,
      totalDuration: wakeTime.difference(bedTime),
      cycles: optimal.cycles,
      qualityRating: null,
      notes: null,
      caffeineIntake: null,
      exercise: null,
      screenTime: null,
    );
    await provider.saveSession(session);
  }

  Future<void> _scheduleWakeAlarm(
    BuildContext context,
    SleepProvider provider,
    SleepCycleOption option,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final timeLabel = TimeHelper.formatTime(
      option.targetTime,
      provider.settings,
    );

    try {
      await provider.scheduleWakeAlarm(option);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.alarmScheduled(timeLabel))),
      );
    } catch (error, stackTrace) {
      debugPrint('Failed to schedule wake alarm: $error');
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'results_screen',
          context: ErrorDescription('scheduling wake alarm'),
        ),
      );
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.notificationSchedulingFailed)),
      );
    }
  }

  Future<void> _scheduleBedtimeReminder(
    BuildContext context,
    SleepProvider provider,
    DateTime bedtime,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final timeLabel = TimeHelper.formatTime(bedtime, provider.settings);

    try {
      await provider.scheduleBedtimeReminder(bedtime);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.bedtimeReminderScheduled(timeLabel))),
      );
    } catch (error, stackTrace) {
      debugPrint('Failed to schedule bedtime reminder: $error');
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'results_screen',
          context: ErrorDescription('scheduling bedtime reminder'),
        ),
      );
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.notificationSchedulingFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.watch<SleepProvider>();
    final result = provider.lastResult;

    if (result == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.recalculate)),
        body: Center(child: Text(l10n.recalculate)),
      );
    }

    final settings = provider.settings;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.recommendedTimes),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_alt_rounded),
            onPressed: () =>
                _createSession(context, provider, result.referenceTime),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _ReferenceCard(
            label: l10n.referenceTime,
            value: TimeHelper.formatTime(result.referenceTime, settings),
          ),
          const SizedBox(height: 16),
          for (final option in result.options)
            ResultCard(
              option: option,
              settings: settings,
              l10n: l10n,
              mode: result.mode,
              onCreateAlarm: () => result.mode == SleepCalculationMode.sleepNow
                  ? _scheduleWakeAlarm(context, provider, option)
                  : _scheduleBedtimeReminder(
                      context,
                      provider,
                      option.targetTime,
                    ),
            ),
        ],
      ),
    );
  }
}

class _ReferenceCard extends StatelessWidget {
  const _ReferenceCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
