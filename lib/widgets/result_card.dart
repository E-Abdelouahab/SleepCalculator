import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/sleep_cycle.dart';
import '../models/user_settings.dart';
import '../services/sleep_calculator_service.dart';
import '../utils/time_helper.dart';
import 'cycle_indicator.dart';
import 'custom_button.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({
    super.key,
    required this.option,
    required this.settings,
    required this.l10n,
    required this.mode,
    required this.onCreateAlarm,
  });

  final SleepCycleOption option;
  final UserSettings settings;
  final AppLocalizations l10n;
  final SleepCalculationMode mode;
  final Future<void> Function() onCreateAlarm;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final headline =
        mode == SleepCalculationMode.sleepNow ? l10n.wakeTime : l10n.bedtime;
    final buttonLabel = mode == SleepCalculationMode.sleepNow
        ? l10n.createAlarm
        : l10n.bedtimeReminder;
    final buttonIcon = mode == SleepCalculationMode.sleepNow
        ? Icons.alarm_add_rounded
        : Icons.notifications_active_rounded;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              headline,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  TimeHelper.formatTime(option.targetTime, settings),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                CycleIndicator(
                  cycles: option.cycles,
                  isOptimal: option.isOptimal,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${l10n.totalSleep}: ${TimeHelper.formatDuration(option.totalDuration, l10n)}',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            CustomButton(
              label: buttonLabel,
              onPressed: onCreateAlarm,
              icon: buttonIcon,
            ),
          ],
        ),
      ),
    );
  }
}

