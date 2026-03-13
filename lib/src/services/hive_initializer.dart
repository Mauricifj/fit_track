import 'package:hive_ce_flutter/hive_flutter.dart';

import '../models/models.dart';

class HiveInitializer {
  HiveInitializer._();

  static const String _boxName = 'daily_records';

  static Future<Box<DailyRecord>> initialize() async {
    await Hive.initFlutter();
    Hive.registerAdapter(DailyRecordAdapter());
    return Hive.openBox<DailyRecord>(_boxName);
  }
}
