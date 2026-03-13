// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FitTrack';

  @override
  String get navHome => 'Home';

  @override
  String get navRegister => 'Register';

  @override
  String get navHistory => 'History';

  @override
  String get greetingMorning => 'Good morning!';

  @override
  String get greetingAfternoon => 'Good afternoon!';

  @override
  String get greetingEvening => 'Good evening!';

  @override
  String get greetingSubtitle => 'How are you feeling today?';

  @override
  String get moodHappy => 'Happy';

  @override
  String get moodGood => 'Good';

  @override
  String get moodNeutral => 'Neutral';

  @override
  String get moodSad => 'Sad';

  @override
  String get moodAwful => 'Awful';

  @override
  String todayMood(String mood) {
    return 'Today\'s mood: $mood';
  }

  @override
  String get emptyDashboardTitle => 'No record today';

  @override
  String get emptyDashboardSubtitle =>
      'Register your mood and health for the day!';

  @override
  String get ctaUpdate => 'Update record';

  @override
  String get ctaRegister => 'Register today';

  @override
  String get registerTitle => 'New Record';

  @override
  String get registerSubtitle => 'How was your day?';

  @override
  String get registerMoodLabel => 'Your mood';

  @override
  String get registerSaveButton => 'Save Record';

  @override
  String get registerSaveSuccess => 'Record saved successfully! 🎉';

  @override
  String get errorSelectMood => 'Please select your mood.';

  @override
  String get errorEnterWater => 'Please enter your water intake.';

  @override
  String get errorEnterSleep => 'Please enter your sleep hours.';

  @override
  String get errorAddExercise => 'Please add at least one exercise.';

  @override
  String get historyTitle => 'History';

  @override
  String get historyEmpty => 'No records yet';

  @override
  String historyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String get historyEmptyTitle => 'Your history is empty';

  @override
  String get historyEmptySubtitle =>
      'Start by recording your mood\nand health for the day!';

  @override
  String get registerWaterLabel => 'Water intake';

  @override
  String get registerWaterHint => 'Amount in ml';

  @override
  String get registerWaterUnit => 'ml';

  @override
  String get registerSleepLabel => 'Sleep hours';

  @override
  String get registerSleepHint => 'Hours of sleep';

  @override
  String get registerSleepUnit => 'h';

  @override
  String get registerExerciseLabel => 'Exercises';

  @override
  String get addExerciseButton => 'Add exercise';

  @override
  String get removeExerciseTooltip => 'Remove';

  @override
  String get exerciseDurationLabel => 'Duration';

  @override
  String get exerciseTypeLabel => 'Exercise';

  @override
  String get exerciseRunning => 'Running';

  @override
  String get exerciseWalking => 'Walking';

  @override
  String get exerciseCycling => 'Cycling';

  @override
  String get exerciseSwimming => 'Swimming';

  @override
  String get exerciseWeightLifting => 'Weight Lifting';

  @override
  String get exerciseYoga => 'Yoga';

  @override
  String get exerciseStretching => 'Stretching';

  @override
  String get exercisePilates => 'Pilates';

  @override
  String get exerciseHiking => 'Hiking';

  @override
  String get exerciseDancing => 'Dancing';

  @override
  String get exerciseJumpRope => 'Jump Rope';

  @override
  String get exerciseBoxing => 'Boxing';

  @override
  String get exerciseOther => 'Other';

  @override
  String get duration15 => '15 min';

  @override
  String get duration30 => '30 min';

  @override
  String get duration45 => '45 min';

  @override
  String get duration60 => '1 h';

  @override
  String get duration90 => '1h 30';

  @override
  String get duration120 => '2 h';

  @override
  String dashboardWater(int amount) {
    return 'Water: $amount ml';
  }

  @override
  String dashboardSleep(String hours) {
    return 'Sleep: $hours h';
  }

  @override
  String dashboardExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '1 exercise',
    );
    return '$_temp0';
  }

  @override
  String dashboardMoodScale(int scale) {
    return 'Mood: $scale/5';
  }

  @override
  String get dashboardDailyGoals => 'Daily Goals';

  @override
  String dashboardGoalProgress(int progress) {
    return '$progress% of goal';
  }

  @override
  String get registerExistingRecordWarning =>
      'You already have an entry for today. Saving will update your current record.';
}
