import 'dart:math';

import 'package:equatable/equatable.dart';

class SleepCycleOption extends Equatable {
  const SleepCycleOption({
    required this.targetTime,
    required this.cycles,
    required this.totalDuration,
    this.isOptimal = false,
  });

  final DateTime targetTime;
  final int cycles;
  final Duration totalDuration;
  final bool isOptimal;

  SleepCycleOption copyWith({
    DateTime? targetTime,
    int? cycles,
    Duration? totalDuration,
    bool? isOptimal,
  }) {
    return SleepCycleOption(
      targetTime: targetTime ?? this.targetTime,
      cycles: cycles ?? this.cycles,
      totalDuration: totalDuration ?? this.totalDuration,
      isOptimal: isOptimal ?? this.isOptimal,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'targetTime': targetTime.toIso8601String(),
      'cycles': cycles,
      'totalDuration': totalDuration.inMinutes,
      'isOptimal': isOptimal,
    };
  }

  factory SleepCycleOption.fromJson(Map<String, dynamic> json) {
    return SleepCycleOption(
      targetTime: DateTime.parse(json['targetTime'] as String),
      cycles: json['cycles'] as int,
      totalDuration: Duration(minutes: json['totalDuration'] as int),
      isOptimal: json['isOptimal'] as bool? ?? false,
    );
  }

  @override
  List<Object?> get props => [targetTime, cycles, totalDuration, isOptimal];
}

class NapSuggestion extends Equatable {
  const NapSuggestion({
    required this.duration,
    required this.description,
  });

  final Duration duration;
  final String description;

  Map<String, dynamic> toJson() {
    return {
      'duration': duration.inMinutes,
      'description': description,
    };
  }

  factory NapSuggestion.fromJson(Map<String, dynamic> json) {
    return NapSuggestion(
      duration: Duration(minutes: json['duration'] as int),
      description: json['description'] as String,
    );
  }

  NapSuggestion copyWith({
    Duration? duration,
    String? description,
  }) {
    return NapSuggestion(
      duration: duration ?? this.duration,
      description: description ?? this.description,
    );
  }

  static List<NapSuggestion> defaults() {
    return const [
      NapSuggestion(
        duration: Duration(minutes: 20),
        description: 'Power Nap',
      ),
      NapSuggestion(
        duration: Duration(minutes: 45),
        description: 'Recharge',
      ),
      NapSuggestion(
        duration: Duration(minutes: 90),
        description: 'Full Cycle',
      ),
    ];
  }

  @override
  List<Object?> get props => [duration, description];
}

Duration alignDurationToCycle(Duration duration, int cycleMinutes) {
  final cycles = max(1, (duration.inMinutes / cycleMinutes).ceil());
  return Duration(minutes: cycleMinutes * cycles);
}

