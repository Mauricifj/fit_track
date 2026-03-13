import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n_extensions.dart';
import '../models/models.dart';

class ExerciseListItem extends StatelessWidget {
  const ExerciseListItem({
    super.key,
    required this.exercise,
    this.compact = false,
  });

  final ExerciseEntry exercise;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: .only(bottom: compact ? 4 : 8),
      padding: .symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 4 : 8,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: .circular(AppSizes.radiusMd),
        border: .all(color: colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Icon(
            _getIcon(exercise.type),
            size: compact ? 14 : 18,
            color: colorScheme.primary,
          ),
          SizedBox(width: compact ? 6 : 10),
          Text(
            exercise.type.label(context),
            style: (compact ? textTheme.labelSmall : textTheme.bodySmall)
                ?.copyWith(fontWeight: .w600, color: colorScheme.onSurface),
          ),
          SizedBox(width: compact ? 4 : 8),
          Container(
            width: 1,
            height: compact ? 10 : 14,
            color: colorScheme.outlineVariant,
          ),
          SizedBox(width: compact ? 4 : 8),
          Text(
            exercise.duration.label(context),
            style: (compact ? textTheme.labelSmall : textTheme.bodySmall)
                ?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  IconData _getIcon(ExerciseType type) {
    return switch (type) {
      .running => Icons.directions_run_rounded,
      .walking => Icons.directions_walk_rounded,
      .cycling => Icons.directions_bike_rounded,
      .swimming => Icons.pool_rounded,
      .weightLifting => Icons.fitness_center_rounded,
      .yoga => Icons.self_improvement_rounded,
      .stretching => Icons.accessibility_new_rounded,
      .pilates => Icons.spa_rounded,
      .hiking => Icons.terrain_rounded,
      .dancing => Icons.music_note_rounded,
      .jumpRope => Icons.repeat_one_rounded,
      .boxing => Icons.sports_mma_rounded,
      .other => Icons.more_horiz_rounded,
    };
  }
}

@Preview()
Widget previewExerciseListItem() {
  return const MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: Locale('pt'),
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: .all(AppSizes.paddingLg),
          child: ExerciseListItem(
            exercise: ExerciseEntry(type: .running, duration: .min30),
          ),
        ),
      ),
    ),
  );
}

@Preview()
Widget previewExerciseListItemCompact() {
  return const MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: Locale('pt'),
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: .all(AppSizes.paddingLg),
          child: ExerciseListItem(
            exercise: ExerciseEntry(type: .yoga, duration: .min60),
            compact: true,
          ),
        ),
      ),
    ),
  );
}
