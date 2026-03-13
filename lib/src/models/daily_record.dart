import 'models.dart';

class DailyRecord {
  DailyRecord({
    required this.id,
    required this.date,
    required this.mood,
    required this.waterMl,
    required this.sleepHours,
    required this.exercises,
  });

  factory DailyRecord.fromJson(Map<String, dynamic> json) {
    return DailyRecord(
      id: json['id'] as String,
      date: .parse(json['date'] as String),
      mood: .values.byName(json['mood'] as String),
      waterMl: json['waterMl'] as int? ?? 0,
      sleepHours: (json['sleepHours'] as num?)?.toDouble() ?? 0.0,
      exercises:
          (json['exercises'] as List<dynamic>?)
              ?.map((e) => ExerciseEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  final String id;
  final DateTime date;
  final Mood mood;
  final int waterMl;
  final double sleepHours;
  final List<ExerciseEntry> exercises;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'mood': mood.name,
      'waterMl': waterMl,
      'sleepHours': sleepHours,
      'exercises': exercises.map((e) => e.toJson()).toList(),
    };
  }

  DailyRecord copyWith({
    String? id,
    DateTime? date,
    Mood? mood,
    int? waterMl,
    double? sleepHours,
    List<ExerciseEntry>? exercises,
  }) {
    return DailyRecord(
      id: id ?? this.id,
      date: date ?? this.date,
      mood: mood ?? this.mood,
      waterMl: waterMl ?? this.waterMl,
      sleepHours: sleepHours ?? this.sleepHours,
      exercises: exercises ?? this.exercises,
    );
  }
}
