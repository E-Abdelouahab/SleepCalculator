import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/sleep_cycle.dart';
import '../providers/sleep_provider.dart';
import '../widgets/custom_button.dart';

class NapScreen extends StatefulWidget {
  const NapScreen({super.key});

  @override
  State<NapScreen> createState() => _NapScreenState();
}

class _NapScreenState extends State<NapScreen> {
  Duration _selectedDuration = const Duration(minutes: 20);
  Timer? _timer;
  Duration _remaining = Duration.zero;

  void _startTimer(Duration duration) {
    _timer?.cancel();
    setState(() {
      _remaining = duration;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remaining.inSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remaining = Duration.zero;
        });
      } else {
        setState(() {
          _remaining -= const Duration(seconds: 1);
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.watch<SleepProvider>();
    final suggestions = provider.napSuggestions();
    if (suggestions.isNotEmpty &&
        !suggestions.any(
          (suggestion) =>
              suggestion.duration.inMinutes == _selectedDuration.inMinutes,
        )) {
      _selectedDuration = suggestions.first.duration;
    }
    if (suggestions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.napCalculator)),
        body: Center(child: Text(l10n.noHistory)),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.napCalculator)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ToggleButtons(
              borderRadius: BorderRadius.circular(16),
              isSelected: suggestions
                  .map(
                    (suggestion) =>
                        suggestion.duration.inMinutes ==
                        _selectedDuration.inMinutes,
                  )
                  .toList(),
              onPressed: (index) {
                final duration = suggestions[index].duration;
                setState(() {
                  _selectedDuration = duration;
                });
              },
              children: suggestions
                  .map(
                    (suggestion) => Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      child: Text(
                        _labelForSuggestion(suggestion, l10n),
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 24),
            Text(
              _formatDuration(_selectedDuration),
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const Spacer(),
            if (_remaining > Duration.zero)
              Text(
                '${l10n.remaining}: ${_formatDuration(_remaining)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            const SizedBox(height: 16),
            CustomButton(
              label: l10n.napTimer,
              icon: Icons.play_arrow_rounded,
              onPressed: () async {
                _startTimer(_selectedDuration);
              },
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (duration.inHours > 0) {
      final hours = duration.inHours.toString().padLeft(2, '0');
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }
}

String _labelForSuggestion(NapSuggestion suggestion, AppLocalizations l10n) {
  switch (suggestion.duration.inMinutes) {
    case 20:
      return l10n.powerNap;
    case 90:
      return l10n.fullCycle;
    default:
      return suggestion.description;
  }
}
