import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/sleep_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/time_picker_widget.dart';
import 'home_screen.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key, required this.mode});

  final HomeAction mode;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  late TimeOfDay _selectedTime;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedTime = TimeOfDay(hour: now.hour, minute: now.minute);
  }

  Future<void> _calculate(BuildContext context) async {
    final navigator = Navigator.of(context);
    final provider = context.read<SleepProvider>();
    final now = DateTime.now();
    final selectedDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    if (widget.mode == HomeAction.sleepNow) {
      await provider.calculateForBedtime(selectedDateTime);
    } else {
      final wakeDateTime =
          selectedDateTime.isBefore(now) ? selectedDateTime.add(const Duration(days: 1)) : selectedDateTime;
      await provider.calculateForWakeTime(wakeDateTime);
    }
    if (!mounted) return;
    navigator.pushNamed('/results');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = widget.mode == HomeAction.sleepNow
        ? l10n.sleepNowAction
        : l10n.wakeAtAction;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.selectTime,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            TimePickerWidget(
              initialTime: _selectedTime,
              onTimeSelected: (time) {
                setState(() => _selectedTime = time);
              },
            ),
            const Spacer(),
            CustomButton(
              label: l10n.recalculate,
              icon: Icons.calculate_rounded,
              onPressed: () => _calculate(context),
            ),
          ],
        ),
      ),
    );
  }
}

