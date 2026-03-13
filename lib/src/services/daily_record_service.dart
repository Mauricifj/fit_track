import 'package:hive_ce/hive.dart';

import '../models/models.dart';

class DailyRecordService {
  DailyRecordService({required Box<DailyRecord> box}) : _box = box;

  final Box<DailyRecord> _box;

  Future<void> addRecord(DailyRecord record) async {
    await _box.put(record.id, record);
  }

  List<DailyRecord> getAllRecords() {
    final records = _box.values.toList();
    records.sort((a, b) => b.date.compareTo(a.date));
    return records;
  }

  DailyRecord? getRecordByDate(DateTime date) {
    return _box.values
        .where(
          (r) =>
              r.date.year == date.year &&
              r.date.month == date.month &&
              r.date.day == date.day,
        )
        .lastOrNull;
  }

  List<DailyRecord> getWeeklyRecords() {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    return _box.values.where((r) => r.date.isAfter(weekAgo)).toList();
  }

  Future<void> updateRecord(DailyRecord record) async {
    await _box.put(record.id, record);
  }

  Future<void> deleteRecord(String id) async {
    await _box.delete(id);
  }

  Future<void> clearAllRecords() async {
    await _box.clear();
  }
}
