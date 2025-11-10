import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tips = _educationContent(l10n);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.education),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          final item = tips[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 12),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Text(item.content),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<_EducationItem> _educationContent(AppLocalizations l10n) {
    return [
      _EducationItem(
        title: l10n.bedtimeTipsTitle,
        content:
            'Maintain a consistent sleep schedule, even on weekends, to support your internal clock.',
      ),
      _EducationItem(
        title: 'Sleep Cycle Basics',
        content:
            'A typical sleep cycle lasts around 90 minutes and includes phases of light, deep, and REM sleep.',
      ),
      _EducationItem(
        title: 'Evening Routine',
        content:
            'Reduce screen time 60 minutes before bed. Opt for calming activities like reading.',
      ),
      _EducationItem(
        title: 'Caffeine Myth',
        content:
            'Caffeine can remain in your system for up to 6 hours. Avoid late afternoon coffee to improve sleep quality.',
      ),
      _EducationItem(
        title: 'Environment',
        content:
            'Keep your bedroom dark, quiet, and cool (around 18°C) for optimal sleep.',
      ),
    ];
  }
}

class _EducationItem {
  const _EducationItem({required this.title, required this.content});

  final String title;
  final String content;
}

