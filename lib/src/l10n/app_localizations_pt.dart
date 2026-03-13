// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'FitTrack';

  @override
  String get navHome => 'Início';

  @override
  String get navRegister => 'Registrar';

  @override
  String get navHistory => 'Histórico';

  @override
  String get greetingMorning => 'Bom dia!';

  @override
  String get greetingAfternoon => 'Boa tarde!';

  @override
  String get greetingEvening => 'Boa noite!';

  @override
  String get greetingSubtitle => 'Como você está se sentindo hoje?';

  @override
  String get moodHappy => 'Feliz';

  @override
  String get moodGood => 'Bem';

  @override
  String get moodNeutral => 'Neutro';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodAwful => 'Péssimo';

  @override
  String todayMood(String mood) {
    return 'Humor de hoje: $mood';
  }

  @override
  String get emptyDashboardTitle => 'Nenhum registro hoje';

  @override
  String get emptyDashboardSubtitle => 'Registre seu humor e saúde do dia!';

  @override
  String get ctaUpdate => 'Atualizar registro';

  @override
  String get ctaRegister => 'Registrar hoje';

  @override
  String get registerTitle => 'Novo Registro';

  @override
  String get registerSubtitle => 'Como foi o seu dia?';

  @override
  String get registerMoodLabel => 'Seu humor';

  @override
  String get registerSaveButton => 'Salvar Registro';

  @override
  String get registerSaveSuccess => 'Registro salvo com sucesso! 🎉';

  @override
  String get errorSelectMood => 'Selecione seu humor do dia.';

  @override
  String get errorEnterWater => 'Informe seu consumo de água.';

  @override
  String get errorEnterSleep => 'Informe suas horas de sono.';

  @override
  String get errorAddExercise => 'Adicione pelo menos um exercício.';

  @override
  String get historyTitle => 'Histórico';

  @override
  String get historyEmpty => 'Nenhum registro ainda';

  @override
  String historyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      one: '1 registro',
    );
    return '$_temp0';
  }

  @override
  String get historyEmptyTitle => 'Seu histórico está vazio';

  @override
  String get historyEmptySubtitle =>
      'Comece registrando seu humor\ne saúde do dia!';

  @override
  String get registerWaterLabel => 'Consumo de água';

  @override
  String get registerWaterHint => 'Quantidade em ml';

  @override
  String get registerWaterUnit => 'ml';

  @override
  String get registerSleepLabel => 'Horas de sono';

  @override
  String get registerSleepHint => 'Horas dormidas';

  @override
  String get registerSleepUnit => 'h';

  @override
  String get registerExerciseLabel => 'Exercícios';

  @override
  String get addExerciseButton => 'Adicionar exercício';

  @override
  String get removeExerciseTooltip => 'Remover';

  @override
  String get exerciseDurationLabel => 'Duração';

  @override
  String get exerciseTypeLabel => 'Exercício';

  @override
  String get exerciseRunning => 'Corrida';

  @override
  String get exerciseWalking => 'Caminhada';

  @override
  String get exerciseCycling => 'Ciclismo';

  @override
  String get exerciseSwimming => 'Natação';

  @override
  String get exerciseWeightLifting => 'Musculação';

  @override
  String get exerciseYoga => 'Yoga';

  @override
  String get exerciseStretching => 'Alongamento';

  @override
  String get exercisePilates => 'Pilates';

  @override
  String get exerciseHiking => 'Trilha';

  @override
  String get exerciseDancing => 'Dança';

  @override
  String get exerciseJumpRope => 'Pular Corda';

  @override
  String get exerciseBoxing => 'Boxe';

  @override
  String get exerciseOther => 'Outro';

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
    return 'Água: $amount ml';
  }

  @override
  String dashboardSleep(String hours) {
    return 'Sono: $hours h';
  }

  @override
  String dashboardExerciseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercícios',
      one: '1 exercício',
    );
    return '$_temp0';
  }

  @override
  String dashboardMoodScale(int scale) {
    return 'Humor: $scale/5';
  }

  @override
  String get dashboardDailyGoals => 'Metas Diárias';

  @override
  String dashboardGoalProgress(int progress) {
    return '$progress% da meta';
  }

  @override
  String get registerExistingRecordWarning =>
      'Você já tem um registro para hoje. Salvar irá atualizar o registro atual.';
}
