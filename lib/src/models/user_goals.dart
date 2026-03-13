import '../core/app_configs.dart';

class UserGoals {
  const UserGoals({
    this.waterMl = AppConfigs.goalWaterMl,
    this.sleepHours = AppConfigs.goalSleepHours,
    this.exerciseMinutes = AppConfigs.goalExerciseMinutes,
  });

  final int waterMl;
  final double sleepHours;
  final int exerciseMinutes;

  UserGoals copyWith({int? waterMl, double? sleepHours, int? exerciseMinutes}) {
    return UserGoals(
      waterMl: waterMl ?? this.waterMl,
      sleepHours: sleepHours ?? this.sleepHours,
      exerciseMinutes: exerciseMinutes ?? this.exerciseMinutes,
    );
  }
}
