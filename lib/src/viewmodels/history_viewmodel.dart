import 'package:flutter/foundation.dart';

import '../models/models.dart';
import '../services/services.dart';

class HistoryViewModel extends ChangeNotifier {
  HistoryViewModel({required DailyRecordService service}) : _service = service;

  final DailyRecordService _service;

  List<DailyRecord> _records = [];
  bool _isLoading = false;

  List<DailyRecord> get records => _records;
  bool get isLoading => _isLoading;

  void loadRecords() {
    _isLoading = true;
    notifyListeners();

    _records = _service.getAllRecords();

    _isLoading = false;
    notifyListeners();
  }
}
