import 'package:fit_track/src/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('fromJson / toJson roundtrip', () {
    test('preserves all fields', () {
      const original = ExerciseEntry(type: .swimming, duration: .min90);

      final json = original.toJson();
      final restored = ExerciseEntry.fromJson(json);

      expect(restored.type, original.type);
      expect(restored.duration, original.duration);
    });

    test('works for all exercise types', () {
      for (final type in ExerciseType.values) {
        final entry = ExerciseEntry(type: type, duration: .min30);

        final restored = ExerciseEntry.fromJson(entry.toJson());
        expect(restored.type, type);
      }
    });

    test('works for all durations', () {
      for (final duration in ExerciseDuration.values) {
        final entry = ExerciseEntry(type: .running, duration: duration);

        final restored = ExerciseEntry.fromJson(entry.toJson());
        expect(restored.duration, duration);
      }
    });
  });

  group('copyWith', () {
    test('returns a copy with updated fields', () {
      const original = ExerciseEntry(type: .running, duration: .min30);

      final copy = original.copyWith(type: .yoga, duration: .min60);

      expect(copy.type, ExerciseType.yoga);
      expect(copy.duration, ExerciseDuration.min60);
    });

    test('preserves unchanged fields', () {
      const original = ExerciseEntry(type: .cycling, duration: .min45);

      final copy = original.copyWith(type: .hiking);

      expect(copy.type, ExerciseType.hiking);
      expect(copy.duration, ExerciseDuration.min45);
    });
  });
}
