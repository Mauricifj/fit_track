import 'package:hive_ce/hive.dart';

import 'models.dart';

class DailyRecordAdapter extends TypeAdapter<DailyRecord> {
  @override
  final int typeId = 0;

  @override
  DailyRecord read(BinaryReader reader) {
    final fields = reader.readMap().cast<String, dynamic>();
    return DailyRecord(
      id: fields['id'] as String,
      date: .parse(fields['date'] as String),
      mood: .values.byName(fields['mood'] as String),
      waterMl: fields['waterMl'] as int? ?? 0,
      sleepHours: (fields['sleepHours'] as num?)?.toDouble() ?? 0.0,
      exercises: _readExercises(fields['exercises']),
    );
  }

  List<ExerciseEntry> _readExercises(dynamic raw) {
    if (raw is! List) return [];
    return raw
        .whereType<Map>()
        .map(
          (e) => ExerciseEntry(
            type: .values.byName(e['type'] as String),
            duration: .values.byName(e['duration'] as String),
          ),
        )
        .toList();
  }

  @override
  void write(BinaryWriter writer, DailyRecord obj) {
    writer.writeMap({
      'id': obj.id,
      'date': obj.date.toIso8601String(),
      'mood': obj.mood.name,
      'waterMl': obj.waterMl,
      'sleepHours': obj.sleepHours,
      'exercises': obj.exercises
          .map((e) => {'type': e.type.name, 'duration': e.duration.name})
          .toList(),
    });
  }
}
