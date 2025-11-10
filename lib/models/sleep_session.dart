import 'package:equatable/equatable.dart';

class SleepSession extends Equatable {
  const SleepSession({
    required this.id,
    required this.bedTime,
    required this.wakeTime,
    required this.totalDuration,
    required this.cycles,
    this.qualityRating,
    this.notes,
    this.caffeineIntake,
    this.exercise,
    this.screenTime,
    this.createdAt,
  });

  final String id;
  final DateTime bedTime;
  final DateTime wakeTime;
  final Duration totalDuration;
  final int cycles;
  final int? qualityRating; // 1-5
  final String? notes;
  final bool? caffeineIntake;
  final bool? exercise;
  final bool? screenTime;
  final DateTime? createdAt;

  SleepSession copyWith({
    String? id,
    DateTime? bedTime,
    DateTime? wakeTime,
    Duration? totalDuration,
    int? cycles,
    int? qualityRating,
    String? notes,
    bool? caffeineIntake,
    bool? exercise,
    bool? screenTime,
    DateTime? createdAt,
  }) {
    return SleepSession(
      id: id ?? this.id,
      bedTime: bedTime ?? this.bedTime,
      wakeTime: wakeTime ?? this.wakeTime,
      totalDuration: totalDuration ?? this.totalDuration,
      cycles: cycles ?? this.cycles,
      qualityRating: qualityRating ?? this.qualityRating,
      notes: notes ?? this.notes,
      caffeineIntake: caffeineIntake ?? this.caffeineIntake,
      exercise: exercise ?? this.exercise,
      screenTime: screenTime ?? this.screenTime,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bedTime': bedTime.toIso8601String(),
      'wakeTime': wakeTime.toIso8601String(),
      'totalDuration': totalDuration.inMinutes,
      'cycles': cycles,
      'qualityRating': qualityRating,
      'notes': notes,
      'caffeineIntake': caffeineIntake,
      'exercise': exercise,
      'screenTime': screenTime,
      'createdAt': (createdAt ?? DateTime.now()).toIso8601String(),
    };
  }

  factory SleepSession.fromJson(Map<String, dynamic> json) {
    return SleepSession(
      id: json['id'] as String,
      bedTime: DateTime.parse(json['bedTime'] as String),
      wakeTime: DateTime.parse(json['wakeTime'] as String),
      totalDuration: Duration(minutes: json['totalDuration'] as int),
      cycles: json['cycles'] as int,
      qualityRating: json['qualityRating'] as int?,
      notes: json['notes'] as String?,
      caffeineIntake: json['caffeineIntake'] as bool?,
      exercise: json['exercise'] as bool?,
      screenTime: json['screenTime'] as bool?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
    );
  }

  @override
  List<Object?> get props => [
        id,
        bedTime,
        wakeTime,
        totalDuration,
        cycles,
        qualityRating,
        notes,
        caffeineIntake,
        exercise,
        screenTime,
        createdAt,
      ];
}

