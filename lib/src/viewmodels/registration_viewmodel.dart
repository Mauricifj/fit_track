import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../core/core.dart';
import '../models/models.dart';
import '../services/services.dart';

enum RegistrationError { selectMood, enterWater, enterSleep }

class RegistrationViewModel extends ChangeNotifier {
  RegistrationViewModel({required DailyRecordService service})
    : _service = service;

  final DailyRecordService _service;
  static const _uuid = Uuid();

  Mood? _selectedMood;
  int _waterMl = 0;
  double _sleepHours = 0.0;
  final List<ExerciseEntry> _exercises = [];
  RegistrationError? _error;
  bool _isSaved = false;

  Mood? get selectedMood => _selectedMood;
  int get waterMl => _waterMl;
  double get sleepHours => _sleepHours;
  List<ExerciseEntry> get exercises => .unmodifiable(_exercises);
  RegistrationError? get error => _error;
  bool get isSaved => _isSaved;

  bool get canAddExercise => _exercises.length < AppConfigs.maxExercises;

  bool get hasExistingRecord => _service.getRecordByDate(.now()) != null;

  void selectMood(Mood mood) {
    _selectedMood = mood;
    _error = null;
    notifyListeners();
  }

  void setWaterMl(int value) {
    _waterMl = value;
    notifyListeners();
  }

  void setSleepHours(double value) {
    _sleepHours = value;
    notifyListeners();
  }

  void addExercise() {
    if (!canAddExercise) return;
    _exercises.add(const ExerciseEntry(type: .running, duration: .min30));
    _error = null;
    notifyListeners();
  }

  void updateExercise(int index, ExerciseEntry entry) {
    if (index < 0 || index >= _exercises.length) return;
    _exercises[index] = entry;
    notifyListeners();
  }

  void removeExercise(int index) {
    if (index < 0 || index >= _exercises.length) return;
    _exercises.removeAt(index);
    notifyListeners();
  }

  bool validate() {
    if (_selectedMood == null) {
      _error = .selectMood;
      notifyListeners();
      return false;
    }
    if (_waterMl <= 0) {
      _error = .enterWater;
      notifyListeners();
      return false;
    }
    if (_sleepHours <= 0) {
      _error = .enterSleep;
      notifyListeners();
      return false;
    }
    _error = null;
    notifyListeners();
    return true;
  }

  Future<bool> saveRecord() async {
    if (!validate()) return false;

    final existingRecord = _service.getRecordByDate(.now());

    final record = DailyRecord(
      id: existingRecord?.id ?? _uuid.v4(),
      date: existingRecord?.date ?? .now(),
      mood: _selectedMood!,
      waterMl: _waterMl,
      sleepHours: _sleepHours,
      exercises: .of(_exercises),
    );

    await _service.addRecord(record);
    _isSaved = true;
    notifyListeners();
    _resetForm();
    return true;
  }

  Future<void> seedDemoData() async {
    final now = DateTime.now();
    const moods = Mood.values;

    for (int i = 0; i < 10; i++) {
      final date = now.subtract(Duration(days: i));
      final record = DailyRecord(
        id: _uuid.v4(),
        date: date,
        mood: moods[i % moods.length],
        waterMl: 2000 + (i * 200),
        sleepHours: 7.0 + (i % 2),
        exercises: [
          const ExerciseEntry(type: .walking, duration: .min30),
          if (i % 2 == 0) const ExerciseEntry(type: .running, duration: .min45),
        ],
      );
      await _service.addRecord(record);
    }
    notifyListeners();
  }

  Future<void> resetData() async {
    await _service.clearAllRecords();
    _resetForm();
    notifyListeners();
  }

  void _resetForm() {
    _selectedMood = null;
    _waterMl = 0;
    _sleepHours = 0.0;
    _exercises.clear();
    _error = null;
    _isSaved = false;
  }
}
