import '../models/mood.dart';
import 'app_localizations.dart';

extension MoodL10n on Mood {
  String label(AppLocalizations l10n) {
    return switch (this) {
      .happy => l10n.moodHappy,
      .good => l10n.moodGood,
      .neutral => l10n.moodNeutral,
      .sad => l10n.moodSad,
      .awful => l10n.moodAwful,
    };
  }
}
