import 'package:fit_track/src/models/models.dart';
import 'package:fit_track/src/services/services.dart';
import 'package:fit_track/src/viewmodels/viewmodels.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_box.dart';

void main() {
  late FakeBox fakeBox;
  late DailyRecordService service;
  late DashboardViewModel viewModel;

  setUp(() {
    fakeBox = FakeBox();
    service = DailyRecordService(box: fakeBox);
    viewModel = DashboardViewModel(service: service);
  });

  DailyRecord createTodayRecord({
    String id = 'today',
    int waterMl = 2000,
    double sleepHours = 7.0,
    List<ExerciseEntry> exercises = const [],
  }) {
    return DailyRecord(
      id: id,
      date: .now(),
      mood: .happy,
      waterMl: waterMl,
      sleepHours: sleepHours,
      exercises: exercises,
    );
  }

  group('initial state', () {
    test('todayRecord is null and isLoading is false', () {
      expect(viewModel.todayRecord, isNull);
      expect(viewModel.isLoading, isFalse);
    });
  });

  group('loadDashboard', () {
    test('populates todayRecord when record exists', () async {
      final record = createTodayRecord();
      await service.addRecord(record);

      viewModel.loadDashboard();

      expect(viewModel.todayRecord, isNotNull);
      expect(viewModel.todayRecord!.id, 'today');
    });

    test('leaves todayRecord null when no record exists', () {
      viewModel.loadDashboard();
      expect(viewModel.todayRecord, isNull);
    });
  });

  group('progress getters', () {
    test('return 0.0 when todayRecord is null', () {
      expect(viewModel.waterProgress, 0.0);
      expect(viewModel.sleepProgress, 0.0);
      expect(viewModel.exerciseProgress, 0.0);
    });

    test('waterProgress calculates correctly', () async {
      // Default goal is 3000 ml.
      final record = createTodayRecord(waterMl: 1500);
      await service.addRecord(record);
      viewModel.loadDashboard();

      expect(viewModel.waterProgress, 0.5);
    });

    test('waterProgress clamps to 1.0 when over goal', () async {
      final record = createTodayRecord(waterMl: 5000);
      await service.addRecord(record);
      viewModel.loadDashboard();

      expect(viewModel.waterProgress, 1.0);
    });

    test('sleepProgress calculates correctly', () async {
      // Default goal is 8.0 hours.
      final record = createTodayRecord(sleepHours: 4.0);
      await service.addRecord(record);
      viewModel.loadDashboard();

      expect(viewModel.sleepProgress, 0.5);
    });

    test('exerciseProgress calculates from total minutes', () async {
      // Default goal is 30 minutes.
      final record = createTodayRecord(
        exercises: const [
          ExerciseEntry(type: .running, duration: .min15),
          ExerciseEntry(type: .walking, duration: .min15),
        ],
      );
      await service.addRecord(record);
      viewModel.loadDashboard();

      expect(viewModel.exerciseProgress, 1.0);
    });
  });
}
