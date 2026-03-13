import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In pt, this message translates to:
  /// **'FitTrack'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get navHome;

  /// No description provided for @navRegister.
  ///
  /// In pt, this message translates to:
  /// **'Registrar'**
  String get navRegister;

  /// No description provided for @navHistory.
  ///
  /// In pt, this message translates to:
  /// **'Histórico'**
  String get navHistory;

  /// No description provided for @greetingMorning.
  ///
  /// In pt, this message translates to:
  /// **'Bom dia!'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In pt, this message translates to:
  /// **'Boa tarde!'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In pt, this message translates to:
  /// **'Boa noite!'**
  String get greetingEvening;

  /// No description provided for @greetingSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Como você está se sentindo hoje?'**
  String get greetingSubtitle;

  /// No description provided for @moodHappy.
  ///
  /// In pt, this message translates to:
  /// **'Feliz'**
  String get moodHappy;

  /// No description provided for @moodGood.
  ///
  /// In pt, this message translates to:
  /// **'Bem'**
  String get moodGood;

  /// No description provided for @moodNeutral.
  ///
  /// In pt, this message translates to:
  /// **'Neutro'**
  String get moodNeutral;

  /// No description provided for @moodSad.
  ///
  /// In pt, this message translates to:
  /// **'Triste'**
  String get moodSad;

  /// No description provided for @moodAwful.
  ///
  /// In pt, this message translates to:
  /// **'Péssimo'**
  String get moodAwful;

  /// No description provided for @todayMood.
  ///
  /// In pt, this message translates to:
  /// **'Humor de hoje: {mood}'**
  String todayMood(String mood);

  /// No description provided for @emptyDashboardTitle.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum registro hoje'**
  String get emptyDashboardTitle;

  /// No description provided for @emptyDashboardSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Registre seu humor e saúde do dia!'**
  String get emptyDashboardSubtitle;

  /// No description provided for @ctaUpdate.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar registro'**
  String get ctaUpdate;

  /// No description provided for @ctaRegister.
  ///
  /// In pt, this message translates to:
  /// **'Registrar hoje'**
  String get ctaRegister;

  /// No description provided for @registerTitle.
  ///
  /// In pt, this message translates to:
  /// **'Novo Registro'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Como foi o seu dia?'**
  String get registerSubtitle;

  /// No description provided for @registerMoodLabel.
  ///
  /// In pt, this message translates to:
  /// **'Seu humor'**
  String get registerMoodLabel;

  /// No description provided for @registerSaveButton.
  ///
  /// In pt, this message translates to:
  /// **'Salvar Registro'**
  String get registerSaveButton;

  /// No description provided for @registerSaveSuccess.
  ///
  /// In pt, this message translates to:
  /// **'Registro salvo com sucesso! 🎉'**
  String get registerSaveSuccess;

  /// No description provided for @errorSelectMood.
  ///
  /// In pt, this message translates to:
  /// **'Selecione seu humor do dia.'**
  String get errorSelectMood;

  /// No description provided for @errorEnterWater.
  ///
  /// In pt, this message translates to:
  /// **'Informe seu consumo de água.'**
  String get errorEnterWater;

  /// No description provided for @errorEnterSleep.
  ///
  /// In pt, this message translates to:
  /// **'Informe suas horas de sono.'**
  String get errorEnterSleep;

  /// No description provided for @errorAddExercise.
  ///
  /// In pt, this message translates to:
  /// **'Adicione pelo menos um exercício.'**
  String get errorAddExercise;

  /// No description provided for @historyTitle.
  ///
  /// In pt, this message translates to:
  /// **'Histórico'**
  String get historyTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum registro ainda'**
  String get historyEmpty;

  /// No description provided for @historyCount.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 registro} other{{count} registros}}'**
  String historyCount(int count);

  /// No description provided for @historyEmptyTitle.
  ///
  /// In pt, this message translates to:
  /// **'Seu histórico está vazio'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptySubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Comece registrando seu humor\ne saúde do dia!'**
  String get historyEmptySubtitle;

  /// No description provided for @registerWaterLabel.
  ///
  /// In pt, this message translates to:
  /// **'Consumo de água'**
  String get registerWaterLabel;

  /// No description provided for @registerWaterHint.
  ///
  /// In pt, this message translates to:
  /// **'Quantidade em ml'**
  String get registerWaterHint;

  /// No description provided for @registerWaterUnit.
  ///
  /// In pt, this message translates to:
  /// **'ml'**
  String get registerWaterUnit;

  /// No description provided for @registerSleepLabel.
  ///
  /// In pt, this message translates to:
  /// **'Horas de sono'**
  String get registerSleepLabel;

  /// No description provided for @registerSleepHint.
  ///
  /// In pt, this message translates to:
  /// **'Horas dormidas'**
  String get registerSleepHint;

  /// No description provided for @registerSleepUnit.
  ///
  /// In pt, this message translates to:
  /// **'h'**
  String get registerSleepUnit;

  /// No description provided for @registerExerciseLabel.
  ///
  /// In pt, this message translates to:
  /// **'Exercícios'**
  String get registerExerciseLabel;

  /// No description provided for @addExerciseButton.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar exercício'**
  String get addExerciseButton;

  /// No description provided for @removeExerciseTooltip.
  ///
  /// In pt, this message translates to:
  /// **'Remover'**
  String get removeExerciseTooltip;

  /// No description provided for @exerciseDurationLabel.
  ///
  /// In pt, this message translates to:
  /// **'Duração'**
  String get exerciseDurationLabel;

  /// No description provided for @exerciseTypeLabel.
  ///
  /// In pt, this message translates to:
  /// **'Exercício'**
  String get exerciseTypeLabel;

  /// No description provided for @exerciseRunning.
  ///
  /// In pt, this message translates to:
  /// **'Corrida'**
  String get exerciseRunning;

  /// No description provided for @exerciseWalking.
  ///
  /// In pt, this message translates to:
  /// **'Caminhada'**
  String get exerciseWalking;

  /// No description provided for @exerciseCycling.
  ///
  /// In pt, this message translates to:
  /// **'Ciclismo'**
  String get exerciseCycling;

  /// No description provided for @exerciseSwimming.
  ///
  /// In pt, this message translates to:
  /// **'Natação'**
  String get exerciseSwimming;

  /// No description provided for @exerciseWeightLifting.
  ///
  /// In pt, this message translates to:
  /// **'Musculação'**
  String get exerciseWeightLifting;

  /// No description provided for @exerciseYoga.
  ///
  /// In pt, this message translates to:
  /// **'Yoga'**
  String get exerciseYoga;

  /// No description provided for @exerciseStretching.
  ///
  /// In pt, this message translates to:
  /// **'Alongamento'**
  String get exerciseStretching;

  /// No description provided for @exercisePilates.
  ///
  /// In pt, this message translates to:
  /// **'Pilates'**
  String get exercisePilates;

  /// No description provided for @exerciseHiking.
  ///
  /// In pt, this message translates to:
  /// **'Trilha'**
  String get exerciseHiking;

  /// No description provided for @exerciseDancing.
  ///
  /// In pt, this message translates to:
  /// **'Dança'**
  String get exerciseDancing;

  /// No description provided for @exerciseJumpRope.
  ///
  /// In pt, this message translates to:
  /// **'Pular Corda'**
  String get exerciseJumpRope;

  /// No description provided for @exerciseBoxing.
  ///
  /// In pt, this message translates to:
  /// **'Boxe'**
  String get exerciseBoxing;

  /// No description provided for @exerciseOther.
  ///
  /// In pt, this message translates to:
  /// **'Outro'**
  String get exerciseOther;

  /// No description provided for @duration15.
  ///
  /// In pt, this message translates to:
  /// **'15 min'**
  String get duration15;

  /// No description provided for @duration30.
  ///
  /// In pt, this message translates to:
  /// **'30 min'**
  String get duration30;

  /// No description provided for @duration45.
  ///
  /// In pt, this message translates to:
  /// **'45 min'**
  String get duration45;

  /// No description provided for @duration60.
  ///
  /// In pt, this message translates to:
  /// **'1 h'**
  String get duration60;

  /// No description provided for @duration90.
  ///
  /// In pt, this message translates to:
  /// **'1h 30'**
  String get duration90;

  /// No description provided for @duration120.
  ///
  /// In pt, this message translates to:
  /// **'2 h'**
  String get duration120;

  /// No description provided for @dashboardWater.
  ///
  /// In pt, this message translates to:
  /// **'Água: {amount} ml'**
  String dashboardWater(int amount);

  /// No description provided for @dashboardSleep.
  ///
  /// In pt, this message translates to:
  /// **'Sono: {hours} h'**
  String dashboardSleep(String hours);

  /// No description provided for @dashboardExerciseCount.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 exercício} other{{count} exercícios}}'**
  String dashboardExerciseCount(int count);

  /// No description provided for @dashboardMoodScale.
  ///
  /// In pt, this message translates to:
  /// **'Humor: {scale}/5'**
  String dashboardMoodScale(int scale);

  /// No description provided for @dashboardDailyGoals.
  ///
  /// In pt, this message translates to:
  /// **'Metas Diárias'**
  String get dashboardDailyGoals;

  /// No description provided for @dashboardGoalProgress.
  ///
  /// In pt, this message translates to:
  /// **'{progress}% da meta'**
  String dashboardGoalProgress(int progress);

  /// No description provided for @registerExistingRecordWarning.
  ///
  /// In pt, this message translates to:
  /// **'Você já tem um registro para hoje. Salvar irá atualizar o registro atual.'**
  String get registerExistingRecordWarning;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
