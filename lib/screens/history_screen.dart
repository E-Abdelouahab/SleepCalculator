import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/sleep_session.dart';
import '../providers/sleep_provider.dart';
import '../utils/time_helper.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.watch<SleepProvider>();
    final sessions = provider.sessions;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.history),
      ),
      body: sessions.isEmpty
          ? Center(child: Text(l10n.noHistory))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final session = sessions[index];
                return _HistoryCard(session: session);
              },
            ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.session});

  final SleepSession session;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SleepProvider>();
    final settings = provider.settings;
    final l10n = AppLocalizations.of(context)!;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${TimeHelper.formatTime(session.bedTime, settings)} → '
              '${TimeHelper.formatTime(session.wakeTime, settings)}',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              '${l10n.totalSleep}: ${TimeHelper.formatDuration(session.totalDuration, l10n)}',
            ),
            if (session.qualityRating != null) ...[
              const SizedBox(height: 8),
              Text('${l10n.quality}: ${session.qualityRating}/5'),
            ],
            if (session.notes?.isNotEmpty ?? false) ...[
              const SizedBox(height: 8),
              Text('${l10n.notes}: ${session.notes}'),
            ],
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () =>
                    provider.deleteSession(session.id),
              ),
            )
          ],
        ),
      ),
    );
  }
}

