import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/sleep_provider.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.watch<SleepProvider>();
    final data = provider.sleepDurationsByWeekday();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.statistics),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              l10n.statistics,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: LineChart(
                    LineChartData(
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final weekday = value.toInt();
                              const labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                              if (weekday >= 1 && weekday <= 7) {
                                return Text(labels[weekday - 1]);
                              }
                              return const Text('');
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 40,
                            getTitlesWidget: (value, meta) =>
                                Text('${value.toInt()}h'),
                          ),
                        ),
                      ),
                      minX: 1,
                      maxX: 7,
                      minY: 0,
                      lineBarsData: [
                        LineChartBarData(
                          spots: (data.entries.toList()
                                ..sort(
                                  (a, b) =>
                                      int.parse(a.key).compareTo(int.parse(b.key)),
                                ))
                              .map(
                                (entry) => FlSpot(
                                  double.parse(entry.key),
                                  entry.value,
                                ),
                              )
                              .toList(),
                          isCurved: true,
                          color: Theme.of(context).colorScheme.primary,
                          barWidth: 4,
                          dotData: const FlDotData(show: true),
                        ),
                      ],
                      gridData: FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

