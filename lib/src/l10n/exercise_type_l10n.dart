import 'package:flutter/material.dart';

import '../models/models.dart';
import 'app_localizations.dart';

extension ExerciseTypeL10n on ExerciseType {
  String label(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (this) {
      .running => l10n.exerciseRunning,
      .walking => l10n.exerciseWalking,
      .cycling => l10n.exerciseCycling,
      .swimming => l10n.exerciseSwimming,
      .weightLifting => l10n.exerciseWeightLifting,
      .yoga => l10n.exerciseYoga,
      .stretching => l10n.exerciseStretching,
      .pilates => l10n.exercisePilates,
      .hiking => l10n.exerciseHiking,
      .dancing => l10n.exerciseDancing,
      .jumpRope => l10n.exerciseJumpRope,
      .boxing => l10n.exerciseBoxing,
      .other => l10n.exerciseOther,
    };
  }
}
