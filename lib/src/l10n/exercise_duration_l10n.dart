import 'package:flutter/material.dart';

import '../models/models.dart';
import 'app_localizations.dart';

extension ExerciseDurationL10n on ExerciseDuration {
  String label(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (this) {
      ExerciseDuration.min15 => l10n.duration15,
      ExerciseDuration.min30 => l10n.duration30,
      ExerciseDuration.min45 => l10n.duration45,
      ExerciseDuration.min60 => l10n.duration60,
      ExerciseDuration.min90 => l10n.duration90,
      ExerciseDuration.min120 => l10n.duration120,
    };
  }
}
