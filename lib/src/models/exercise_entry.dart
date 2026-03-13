import 'models.dart';

class ExerciseEntry {
  const ExerciseEntry({required this.type, required this.duration});

  factory ExerciseEntry.fromJson(Map<String, dynamic> json) {
    return ExerciseEntry(
      type: .values.byName(json['type'] as String),
      duration: .values.byName(json['duration'] as String),
    );
  }

  final ExerciseType type;
  final ExerciseDuration duration;

  Map<String, dynamic> toJson() {
    return {'type': type.name, 'duration': duration.name};
  }

  ExerciseEntry copyWith({ExerciseType? type, ExerciseDuration? duration}) {
    return ExerciseEntry(
      type: type ?? this.type,
      duration: duration ?? this.duration,
    );
  }
}
