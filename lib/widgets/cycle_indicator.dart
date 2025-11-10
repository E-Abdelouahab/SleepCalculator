import 'package:flutter/material.dart';

class CycleIndicator extends StatelessWidget {
  const CycleIndicator({
    super.key,
    required this.cycles,
    required this.isOptimal,
  });

  final int cycles;
  final bool isOptimal;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final chipColor = isOptimal
        ? colorScheme.secondary
        : colorScheme.secondaryContainer.withAlpha((255 * 0.3).round());
    final textColor =
        isOptimal ? colorScheme.onSecondary : colorScheme.onSecondaryContainer;
    return Chip(
      backgroundColor: chipColor,
      label: Text(
        '$cycles cycles',
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: textColor,
            ),
      ),
      avatar: Icon(
        isOptimal ? Icons.star : Icons.nightlight_round,
        color: textColor,
      ),
    );
  }
}

