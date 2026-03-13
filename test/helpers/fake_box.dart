import 'package:fit_track/src/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

/// In-memory fake of [Box<DailyRecord>] for use in unit tests.
///
/// Only the methods used by [DailyRecordService] are implemented:
/// [put], [delete], [clear], and [values].
class FakeBox extends Fake implements Box<DailyRecord> {
  final Map<dynamic, DailyRecord> _store = {};

  @override
  Iterable<DailyRecord> get values => _store.values;

  @override
  Future<void> put(dynamic key, DailyRecord value) async {
    _store[key] = value;
  }

  @override
  Future<void> delete(dynamic key) async {
    _store.remove(key);
  }

  @override
  Future<int> clear() async {
    final count = _store.length;
    _store.clear();
    return count;
  }
}
