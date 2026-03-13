import 'package:flutter/material.dart';

import 'src/app.dart';
import 'src/services/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final box = await HiveInitializer.initialize();
  final service = DailyRecordService(box: box);

  runApp(FitTrackApp(service: service));
}
