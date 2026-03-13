import 'package:fit_track/src/models/models.dart';
import 'package:fit_track/src/services/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_box.dart';

void main() {
  late FakeBox fakeBox;
  late DailyRecordService service;

  setUp(() {
    fakeBox = FakeBox();
    service = DailyRecordService(box: fakeBox);
  });

  DailyRecord createRecord({
    String id = 'test-id',
    DateTime? date,
    Mood mood = .happy,
    int waterMl = 2000,
    double sleepHours = 8.0,
    List<ExerciseEntry> exercises = const [],
  }) {
    return DailyRecord(
      id: id,
      date: date ?? .now(),
      mood: mood,
      waterMl: waterMl,
      sleepHours: sleepHours,
      exercises: exercises,
    );
  }

  group('addRecord', () {
    test('stores a record', () async {
      final record = createRecord();

      await service.addRecord(record);

      final records = service.getAllRecords();
      expect(records, hasLength(1));
      expect(records.first.id, record.id);
    });
  });

  group('getAllRecords', () {
    test('returns records sorted by date descending', () async {
      final oldest = createRecord(id: 'oldest', date: DateTime(2026));
      final middle = createRecord(id: 'middle', date: DateTime(2026, 1, 15));
      final newest = createRecord(id: 'newest', date: DateTime(2026, 2));

      await service.addRecord(oldest);
      await service.addRecord(newest);
      await service.addRecord(middle);

      final records = service.getAllRecords();
      expect(records.map((r) => r.id), ['newest', 'middle', 'oldest']);
    });

    test('returns empty list when no records exist', () {
      expect(service.getAllRecords(), isEmpty);
    });
  });

  group('getRecordByDate', () {
    test('returns matching record', () async {
      final date = DateTime(2026, 3, 1, 10, 30);
      final record = createRecord(date: date);
      await service.addRecord(record);

      final result = service.getRecordByDate(date);

      expect(result, isNotNull);
      expect(result!.id, record.id);
    });

    test('returns null when no match exists', () {
      final result = service.getRecordByDate(DateTime(2026, 3));
      expect(result, isNull);
    });

    test('matches by date only, ignoring time', () async {
      final record = createRecord(date: DateTime(2026, 3, 1, 10));
      await service.addRecord(record);

      final result = service.getRecordByDate(DateTime(2026, 3, 1, 23, 59));

      expect(result, isNotNull);
      expect(result!.id, record.id);
    });
  });

  group('getWeeklyRecords', () {
    test('returns only records from the last 7 days', () async {
      final recent = createRecord(
        id: 'recent',
        date: .now().subtract(const Duration(days: 3)),
      );
      final old = createRecord(
        id: 'old',
        date: .now().subtract(const Duration(days: 10)),
      );

      await service.addRecord(recent);
      await service.addRecord(old);

      final records = service.getWeeklyRecords();
      expect(records, hasLength(1));
      expect(records.first.id, 'recent');
    });
  });

  group('updateRecord', () {
    test('overwrites existing record', () async {
      final original = createRecord(waterMl: 1000);
      await service.addRecord(original);

      final updated = createRecord(waterMl: 3000);
      await service.updateRecord(updated);

      final records = service.getAllRecords();
      expect(records, hasLength(1));
      expect(records.first.waterMl, 3000);
    });
  });

  group('deleteRecord', () {
    test('removes the record', () async {
      final record = createRecord();
      await service.addRecord(record);

      await service.deleteRecord(record.id);

      expect(service.getAllRecords(), isEmpty);
    });
  });

  group('clearAllRecords', () {
    test('removes all records', () async {
      await service.addRecord(createRecord(id: '1'));
      await service.addRecord(createRecord(id: '2'));
      await service.addRecord(createRecord(id: '3'));

      await service.clearAllRecords();

      expect(service.getAllRecords(), isEmpty);
    });
  });
}
