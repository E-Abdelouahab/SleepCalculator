import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/sleep_session.dart';
import '../providers/sleep_provider.dart';
import '../utils/time_helper.dart';
import '../widgets/custom_button.dart';

enum HomeAction { sleepNow, wakeAt, nap }

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _handleAction(BuildContext context, HomeAction action) {
    switch (action) {
      case HomeAction.sleepNow:
        Navigator.pushNamed(
          context,
          '/calculator',
          arguments: HomeAction.sleepNow,
        );
        break;
      case HomeAction.wakeAt:
        Navigator.pushNamed(
          context,
          '/calculator',
          arguments: HomeAction.wakeAt,
        );
        break;
      case HomeAction.nap:
        Navigator.pushNamed(context, '/nap');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final sleepProvider = context.watch<SleepProvider>();
    final streak = sleepProvider.currentStreak();
    final sessions = sleepProvider.sessions.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _GreetingBanner(streak: streak),
          const SizedBox(height: 20),
          _ActionCard(
            icon: Icons.bedtime_rounded,
            title: l10n.sleepNowAction,
            description: l10n.sleepNowDescription,
            onTap: () => _handleAction(context, HomeAction.sleepNow),
          ),
          const SizedBox(height: 16),
          _ActionCard(
            icon: Icons.alarm_rounded,
            title: l10n.wakeAtAction,
            description: l10n.wakeAtDescription,
            onTap: () => _handleAction(context, HomeAction.wakeAt),
          ),
          const SizedBox(height: 16),
          _ActionCard(
            icon: Icons.weekend_rounded,
            title: l10n.napAction,
            description: l10n.napDescription,
            onTap: () => _handleAction(context, HomeAction.nap),
          ),
          const SizedBox(height: 24),
          Text(l10n.history, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          if (sessions.isEmpty)
            Text(l10n.noHistory, style: Theme.of(context).textTheme.bodyMedium)
          else
            ...sessions.map((session) => _HistoryTile(session: session)),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  label: l10n.statistics,
                  icon: Icons.auto_graph_rounded,
                  onPressed: () async {
                    await Navigator.pushNamed(context, '/statistics');
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomButton(
                  label: l10n.education,
                  icon: Icons.menu_book_rounded,
                  onPressed: () async {
                    await Navigator.pushNamed(context, '/education');
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/history'),
        child: const Icon(Icons.history_rounded),
      ),
    );
  }
}

class _GreetingBanner extends StatelessWidget {
  const _GreetingBanner({required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hour = DateTime.now().hour;
    String greeting;
    if (hour < 12) {
      greeting = l10n.goodMorning;
    } else if (hour < 18) {
      greeting = l10n.goodAfternoon;
    } else {
      greeting = l10n.goodEvening;
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const Icon(Icons.nightlight_round, size: 48, color: Colors.white),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${l10n.streak}: $streak ${l10n.days}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((255 * 0.05).round()),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.primary.withAlpha((255 * 0.1).round()),
              child: Icon(icon, color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.session});

  final SleepSession session;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SleepProvider>();
    final settings = provider.settings;
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.nights_stay_rounded),
        title: Text(
          '${TimeHelper.formatTime(session.bedTime, settings)} → '
          '${TimeHelper.formatTime(session.wakeTime, settings)}',
        ),
        subtitle: Text(TimeHelper.formatDuration(session.totalDuration, l10n)),
        trailing: Icon(Icons.chevron_right, color: colorScheme.primary),
        onTap: () =>
            Navigator.pushNamed(context, '/history', arguments: session.id),
      ),
    );
  }
}
