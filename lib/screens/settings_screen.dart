import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/user_settings.dart';
import '../providers/settings_provider.dart';
import '../providers/sleep_provider.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late UserSettings _draft;

  @override
  void initState() {
    super.initState();
    final settings = context.read<SettingsProvider>().settings;
    _draft = settings;
  }

  void _updateSleepLatency(double value) {
    setState(() {
      _draft = _draft.copyWith(sleepLatencyMinutes: value.toInt());
    });
  }

  void _updateCycleLength(double value) {
    setState(() {
      _draft = _draft.copyWith(sleepCycleMinutes: value.toInt());
    });
  }

  void _updateTheme(PreferredTheme theme) {
    setState(() {
      _draft = _draft.copyWith(preferredTheme: theme);
    });
  }

  void _updateTimeFormat(bool is24h) {
    setState(() {
      _draft = _draft.copyWith(use24hFormat: is24h);
    });
  }

  Future<void> _save(BuildContext context) async {
    final navigator = Navigator.of(context);
    final settingsProvider = context.read<SettingsProvider>();
    final sleepProvider = context.read<SleepProvider>();
    await settingsProvider.update(
      sleepLatencyMinutes: _draft.sleepLatencyMinutes,
      sleepCycleMinutes: _draft.sleepCycleMinutes,
      use24hFormat: _draft.use24hFormat,
      theme: _draft.preferredTheme,
      localeCode: _draft.localeCode,
      preferredWakeWindowMinutes: _draft.preferredWakeWindowMinutes,
    );
    if (!mounted) return;
    sleepProvider.updateSettings(_draft);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _SectionTitle(text: l10n.sleepLatency),
          Slider(
            min: AppConstants.minSleepLatencyMinutes.toDouble(),
            max: AppConstants.maxSleepLatencyMinutes.toDouble(),
            divisions:
                AppConstants.maxSleepLatencyMinutes - AppConstants.minSleepLatencyMinutes,
            label: '${_draft.sleepLatencyMinutes} min',
            value: _draft.sleepLatencyMinutes.toDouble(),
            onChanged: _updateSleepLatency,
          ),
          _SectionTitle(text: l10n.sleepCycle),
          Slider(
            min: AppConstants.minSleepCycleMinutes.toDouble(),
            max: AppConstants.maxSleepCycleMinutes.toDouble(),
            divisions:
                AppConstants.maxSleepCycleMinutes - AppConstants.minSleepCycleMinutes,
            label: '${_draft.sleepCycleMinutes} min',
            value: _draft.sleepCycleMinutes.toDouble(),
            onChanged: _updateCycleLength,
          ),
          _SectionTitle(text: l10n.theme),
          SegmentedButton<PreferredTheme>(
            segments: [
              ButtonSegment(
                value: PreferredTheme.system,
                label: Text(l10n.themeSystem),
              ),
              ButtonSegment(
                value: PreferredTheme.light,
                label: Text(l10n.themeLight),
              ),
              ButtonSegment(
                value: PreferredTheme.dark,
                label: Text(l10n.themeDark),
              ),
            ],
            selected: {_draft.preferredTheme},
            onSelectionChanged: (selection) {
              _updateTheme(selection.first);
            },
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            value: _draft.use24hFormat,
            title: Text(l10n.timeFormat),
            subtitle: Text(_draft.use24hFormat ? l10n.format24h : l10n.format12h),
            onChanged: _updateTimeFormat,
          ),
          const SizedBox(height: 16),
          _SectionTitle(text: l10n.language),
          DropdownButtonFormField<String>(
            initialValue: _draft.localeCode,
            items: [
              DropdownMenuItem(
                value: 'en',
                child: Text(l10n.languageEnglish),
              ),
              DropdownMenuItem(
                value: 'fr',
                child: Text(l10n.languageFrench),
              ),
            ],
            onChanged: (value) {
              if (value == null) return;
              setState(() {
                _draft = _draft.copyWith(localeCode: value);
              });
            },
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => _save(context),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

