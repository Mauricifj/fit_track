import 'package:fit_track/src/models/models.dart';
import 'package:fit_track/src/services/services.dart';
import 'package:fit_track/src/viewmodels/viewmodels.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_box.dart';

void main() {
  late FakeBox fakeBox;
  late DailyRecordService service;
  late HistoryViewModel viewModel;

  setUp(() {
    fakeBox = FakeBox();
    service = DailyRecordService(box: fakeBox);
    viewModel = HistoryViewModel(service: service);
  });

  DailyRecord createRecord({required String id, required DateTime date}) {
    return DailyRecord(
      id: id,
      date: date,
      mood: .neutral,
      waterMl: 1500,
      sleepHours: 7.0,
      exercises: const [],
    );
  }

  group('initial state', () {
    test('records is empty and isLoading is false', () {
      expect(viewModel.records, isEmpty);
      expect(viewModel.isLoading, isFalse);
    });
  });

  group('loadRecords', () {
    test('returns all records sorted by date descending', () async {
      await service.addRecord(createRecord(id: 'a', date: DateTime(2026)));
      await service.addRecord(createRecord(id: 'b', date: DateTime(2026, 2)));

      viewModel.loadRecords();

      expect(viewModel.records, hasLength(2));
      expect(viewModel.records.first.id, 'b');
      expect(viewModel.records.last.id, 'a');
    });

    test('returns empty list when no records exist', () {
      viewModel.loadRecords();
      expect(viewModel.records, isEmpty);
    });
  });
}
