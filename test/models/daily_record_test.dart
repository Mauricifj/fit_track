import 'package:fit_track/src/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  DailyRecord createRecord({
    String id = 'test-id',
    DateTime? date,
    Mood mood = .happy,
    int waterMl = 2500,
    double sleepHours = 7.5,
    List<ExerciseEntry> exercises = const [],
  }) {
    return DailyRecord(
      id: id,
      date: date ?? DateTime(2026, 3, 1, 10, 30),
      mood: mood,
      waterMl: waterMl,
      sleepHours: sleepHours,
      exercises: exercises,
    );
  }

  group('fromJson / toJson roundtrip', () {
    test('preserves all fields', () {
      final original = createRecord(
        exercises: const [ExerciseEntry(type: .running, duration: .min45)],
      );

      final json = original.toJson();
      final restored = DailyRecord.fromJson(json);

      expect(restored.id, original.id);
      expect(restored.date, original.date);
      expect(restored.mood, original.mood);
      expect(restored.waterMl, original.waterMl);
      expect(restored.sleepHours, original.sleepHours);
      expect(restored.exercises, hasLength(1));
      expect(restored.exercises.first.type, ExerciseType.running);
      expect(restored.exercises.first.duration, ExerciseDuration.min45);
    });
  });

  group('fromJson', () {
    test('defaults waterMl to 0 when missing', () {
      final json = {
        'id': '1',
        'date': '2026-03-01T10:00:00.000',
        'mood': 'happy',
        'sleepHours': 7.0,
      };

      final record = DailyRecord.fromJson(json);
      expect(record.waterMl, 0);
    });

    test('defaults sleepHours to 0.0 when missing', () {
      final json = {
        'id': '1',
        'date': '2026-03-01T10:00:00.000',
        'mood': 'happy',
        'waterMl': 2000,
      };

      final record = DailyRecord.fromJson(json);
      expect(record.sleepHours, 0.0);
    });

    test('defaults exercises to empty list when missing', () {
      final json = {
        'id': '1',
        'date': '2026-03-01T10:00:00.000',
        'mood': 'happy',
        'waterMl': 2000,
        'sleepHours': 7.0,
      };

      final record = DailyRecord.fromJson(json);
      expect(record.exercises, isEmpty);
    });
  });

  group('copyWith', () {
    test('returns a copy with updated fields', () {
      final original = createRecord();
      final copy = original.copyWith(mood: .sad, waterMl: 1000);

      expect(copy.mood, Mood.sad);
      expect(copy.waterMl, 1000);
    });

    test('preserves unchanged fields', () {
      final original = createRecord();
      final copy = original.copyWith(mood: .sad);

      expect(copy.id, original.id);
      expect(copy.date, original.date);
      expect(copy.waterMl, original.waterMl);
      expect(copy.sleepHours, original.sleepHours);
      expect(copy.exercises, original.exercises);
    });
  });
}
