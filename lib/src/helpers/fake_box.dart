import 'package:hive_ce/hive.dart';

import '../models/models.dart';

class FakeBox implements Box<DailyRecord> {
  final Map<dynamic, DailyRecord> _store = {};

  @override
  Iterable<DailyRecord> get values => _store.values;

  @override
  Future<void> put(dynamic key, DailyRecord value) async {
    throw UnimplementedError();
  }

  @override
  Future<void> delete(dynamic key) async {
    throw UnimplementedError();
  }

  @override
  Future<int> clear() async {
    throw UnimplementedError();
  }

  @override
  Future<int> add(DailyRecord value) {
    throw UnimplementedError();
  }

  @override
  Future<Iterable<int>> addAll(Iterable<DailyRecord> values) {
    throw UnimplementedError();
  }

  @override
  Future<void> close() {
    throw UnimplementedError();
  }

  @override
  Future<void> compact() {
    throw UnimplementedError();
  }

  @override
  bool containsKey(key) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteAll(Iterable<dynamic> keys) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteAt(int index) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteFromDisk() {
    throw UnimplementedError();
  }

  @override
  Future<void> flush() {
    throw UnimplementedError();
  }

  @override
  DailyRecord? get(key, {DailyRecord? defaultValue}) {
    throw UnimplementedError();
  }

  @override
  DailyRecord? getAt(int index) {
    throw UnimplementedError();
  }

  @override
  bool get isEmpty => throw UnimplementedError();

  @override
  bool get isNotEmpty => throw UnimplementedError();

  @override
  bool get isOpen => throw UnimplementedError();

  @override
  keyAt(int index) {
    throw UnimplementedError();
  }

  @override
  Iterable<dynamic> get keys => throw UnimplementedError();

  @override
  bool get lazy => throw UnimplementedError();

  @override
  int get length => throw UnimplementedError();

  @override
  String get name => throw UnimplementedError();

  @override
  String? get path => throw UnimplementedError();

  @override
  Future<void> putAll(Map<dynamic, DailyRecord> entries) {
    throw UnimplementedError();
  }

  @override
  Future<void> putAt(int index, DailyRecord value) {
    throw UnimplementedError();
  }

  @override
  Map<dynamic, DailyRecord> toMap() {
    throw UnimplementedError();
  }

  @override
  Iterable<DailyRecord> valuesBetween({startKey, endKey}) {
    throw UnimplementedError();
  }

  @override
  Stream<BoxEvent> watch({key}) {
    throw UnimplementedError();
  }
}
