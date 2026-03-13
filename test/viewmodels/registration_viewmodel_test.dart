import 'package:fit_track/src/core/core.dart';
import 'package:fit_track/src/models/models.dart';
import 'package:fit_track/src/services/services.dart';
import 'package:fit_track/src/viewmodels/viewmodels.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_box.dart';

void main() {
  late FakeBox fakeBox;
  late DailyRecordService service;
  late RegistrationViewModel viewModel;

  setUp(() {
    fakeBox = FakeBox();
    service = DailyRecordService(box: fakeBox);
    viewModel = RegistrationViewModel(service: service);
  });

  group('initial state', () {
    test('has default values', () {
      expect(viewModel.selectedMood, isNull);
      expect(viewModel.waterMl, 0);
      expect(viewModel.sleepHours, 0.0);
      expect(viewModel.exercises, isEmpty);
      expect(viewModel.error, isNull);
      expect(viewModel.isSaved, isFalse);
      expect(viewModel.canAddExercise, isTrue);
    });
  });

  group('selectMood', () {
    test('updates selected mood', () {
      viewModel.selectMood(.happy);
      expect(viewModel.selectedMood, Mood.happy);
    });

    test('clears existing error', () {
      // Trigger an error first.
      viewModel.validate();
      expect(viewModel.error, isNotNull);

      viewModel.selectMood(.good);
      expect(viewModel.error, isNull);
    });
  });

  group('setWaterMl', () {
    test('updates water value', () {
      viewModel.setWaterMl(2500);
      expect(viewModel.waterMl, 2500);
    });
  });

  group('setSleepHours', () {
    test('updates sleep value', () {
      viewModel.setSleepHours(7.5);
      expect(viewModel.sleepHours, 7.5);
    });
  });

  group('exercises', () {
    test('addExercise adds a default entry', () {
      viewModel.addExercise();

      expect(viewModel.exercises, hasLength(1));
      expect(viewModel.exercises.first.type, ExerciseType.running);
      expect(viewModel.exercises.first.duration, ExerciseDuration.min30);
    });

    test('addExercise respects maxExercises limit', () {
      for (var i = 0; i < AppConfigs.maxExercises + 1; i++) {
        viewModel.addExercise();
      }

      expect(viewModel.exercises, hasLength(AppConfigs.maxExercises));
      expect(viewModel.canAddExercise, isFalse);
    });

    test('updateExercise updates entry at index', () {
      viewModel.addExercise();

      const updated = ExerciseEntry(type: .yoga, duration: .min60);
      viewModel.updateExercise(0, updated);

      expect(viewModel.exercises.first.type, ExerciseType.yoga);
      expect(viewModel.exercises.first.duration, ExerciseDuration.min60);
    });

    test('updateExercise ignores invalid index', () {
      viewModel.addExercise();

      const updated = ExerciseEntry(type: .yoga, duration: .min60);

      // Should not throw.
      viewModel.updateExercise(-1, updated);
      viewModel.updateExercise(5, updated);

      // Original entry unchanged.
      expect(viewModel.exercises.first.type, ExerciseType.running);
    });

    test('removeExercise removes entry at index', () {
      viewModel.addExercise();
      viewModel.addExercise();

      viewModel.removeExercise(0);

      expect(viewModel.exercises, hasLength(1));
    });

    test('removeExercise ignores invalid index', () {
      viewModel.addExercise();

      // Should not throw.
      viewModel.removeExercise(-1);
      viewModel.removeExercise(5);

      expect(viewModel.exercises, hasLength(1));
    });
  });

  group('validate', () {
    test('fails with selectMood error when no mood', () {
      final result = viewModel.validate();

      expect(result, isFalse);
      expect(viewModel.error, RegistrationError.selectMood);
    });

    test('fails with enterWater error when water is 0', () {
      viewModel.selectMood(.happy);

      final result = viewModel.validate();

      expect(result, isFalse);
      expect(viewModel.error, RegistrationError.enterWater);
    });

    test('fails with enterSleep error when sleep is 0', () {
      viewModel.selectMood(.happy);
      viewModel.setWaterMl(2000);

      final result = viewModel.validate();

      expect(result, isFalse);
      expect(viewModel.error, RegistrationError.enterSleep);
    });

    test('succeeds when all required fields are filled', () {
      viewModel.selectMood(.happy);
      viewModel.setWaterMl(2000);
      viewModel.setSleepHours(7.0);

      final result = viewModel.validate();

      expect(result, isTrue);
      expect(viewModel.error, isNull);
    });
  });

  group('saveRecord', () {
    test('persists record and resets form', () async {
      viewModel.selectMood(.happy);
      viewModel.setWaterMl(2000);
      viewModel.setSleepHours(7.0);

      final result = await viewModel.saveRecord();

      expect(result, isTrue);
      expect(service.getAllRecords(), hasLength(1));

      // Form should be reset.
      expect(viewModel.selectedMood, isNull);
      expect(viewModel.waterMl, 0);
      expect(viewModel.sleepHours, 0.0);
    });

    test('returns false on validation failure', () async {
      final result = await viewModel.saveRecord();

      expect(result, isFalse);
      expect(service.getAllRecords(), isEmpty);
    });

    test('updates existing record for same day', () async {
      viewModel.selectMood(.happy);
      viewModel.setWaterMl(1000);
      viewModel.setSleepHours(6.0);
      await viewModel.saveRecord();

      final firstId = service.getAllRecords().first.id;

      viewModel.selectMood(.good);
      viewModel.setWaterMl(3000);
      viewModel.setSleepHours(8.0);
      await viewModel.saveRecord();

      final records = service.getAllRecords();
      expect(records, hasLength(1));
      expect(records.first.id, firstId);
      expect(records.first.waterMl, 3000);
    });
  });

  group('hasExistingRecord', () {
    test('returns false when no record exists', () {
      expect(viewModel.hasExistingRecord, isFalse);
    });

    test('returns true after saving a record', () async {
      viewModel.selectMood(.happy);
      viewModel.setWaterMl(2000);
      viewModel.setSleepHours(7.0);
      await viewModel.saveRecord();

      expect(viewModel.hasExistingRecord, isTrue);
    });
  });

  group('seedDemoData', () {
    test('creates 10 records', () async {
      await viewModel.seedDemoData();

      expect(service.getAllRecords(), hasLength(10));
    });
  });

  group('resetData', () {
    test('clears all records and resets form', () async {
      viewModel.selectMood(.happy);
      viewModel.setWaterMl(2000);
      viewModel.setSleepHours(7.0);
      await viewModel.saveRecord();

      await viewModel.resetData();

      expect(service.getAllRecords(), isEmpty);
      expect(viewModel.selectedMood, isNull);
      expect(viewModel.waterMl, 0);
    });
  });

  group('notifyListeners', () {
    test('is called on state changes', () {
      var callCount = 0;
      viewModel.addListener(() => callCount++);

      viewModel.selectMood(.happy);
      viewModel.setWaterMl(1000);
      viewModel.setSleepHours(6.0);

      expect(callCount, 3);
    });
  });
}
