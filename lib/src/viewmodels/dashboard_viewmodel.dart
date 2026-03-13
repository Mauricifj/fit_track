import 'package:flutter/foundation.dart';

import '../models/models.dart';
import '../services/services.dart';

class DashboardViewModel extends ChangeNotifier {
  DashboardViewModel({required DailyRecordService service})
    : _service = service;

  final DailyRecordService _service;
  final UserGoals goals = const UserGoals();

  DailyRecord? _todayRecord;
  bool _isLoading = false;

  DailyRecord? get todayRecord => _todayRecord;
  bool get isLoading => _isLoading;

  double get waterProgress {
    if (todayRecord == null) return 0.0;
    return (todayRecord!.waterMl / goals.waterMl).clamp(0.0, 1.0);
  }

  double get sleepProgress {
    if (todayRecord == null) return 0.0;
    return (todayRecord!.sleepHours / goals.sleepHours).clamp(0.0, 1.0);
  }

  double get exerciseProgress {
    if (todayRecord == null) return 0.0;
    final totalMinutes = todayRecord!.exercises.fold<int>(
      0,
      (sum, e) => sum + e.duration.minutes,
    );
    return (totalMinutes / goals.exerciseMinutes).clamp(0.0, 1.0);
  }

  void loadDashboard() {
    _isLoading = true;
    notifyListeners();

    _todayRecord = _service.getRecordByDate(.now());

    _isLoading = false;
    notifyListeners();
  }
}
