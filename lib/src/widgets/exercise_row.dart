import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n_extensions.dart';
import '../models/models.dart';

class ExerciseRow extends StatelessWidget {
  const ExerciseRow({
    super.key,
    required this.entry,
    required this.onChanged,
    required this.onRemove,
  });

  final ExerciseEntry entry;
  final ValueChanged<ExerciseEntry> onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const .only(bottom: AppSizes.spacingSm),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: DropdownButtonFormField<ExerciseDuration>(
              initialValue: entry.duration,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.exerciseDurationLabel,
                filled: true,
                fillColor: colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.5,
                ),
                border: OutlineInputBorder(
                  borderRadius: .circular(AppSizes.radiusMd),
                  borderSide: .none,
                ),
                contentPadding: const .symmetric(
                  horizontal: AppSizes.paddingSm,
                  vertical: AppSizes.paddingSm,
                ),
              ),
              items: ExerciseDuration.values
                  .map(
                    (d) => DropdownMenuItem(
                      value: d,
                      child: Text(d.label(context)),
                    ),
                  )
                  .toList(),
              onChanged: (d) {
                if (d != null) {
                  onChanged(entry.copyWith(duration: d));
                }
              },
            ),
          ),
          const SizedBox(width: AppSizes.spacingSm),
          Expanded(
            flex: 3,
            child: DropdownButtonFormField<ExerciseType>(
              initialValue: entry.type,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.exerciseTypeLabel,
                filled: true,
                fillColor: colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.5,
                ),
                border: OutlineInputBorder(
                  borderRadius: .circular(AppSizes.radiusMd),
                  borderSide: .none,
                ),
                contentPadding: const .symmetric(
                  horizontal: AppSizes.paddingSm,
                  vertical: AppSizes.paddingSm,
                ),
              ),
              items: ExerciseType.values
                  .map(
                    (t) => DropdownMenuItem(
                      value: t,
                      child: Text(t.label(context)),
                    ),
                  )
                  .toList(),
              onChanged: (t) {
                if (t != null) {
                  onChanged(entry.copyWith(type: t));
                }
              },
            ),
          ),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.remove_circle_outline),
            tooltip: l10n.removeExerciseTooltip,
            color: colorScheme.error,
          ),
        ],
      ),
    );
  }
}

@Preview()
Widget previewExerciseRow() {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('pt'),
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const .all(AppSizes.paddingLg),
          child: ExerciseRow(
            entry: const ExerciseEntry(type: .running, duration: .min30),
            onChanged: (entry) {},
            onRemove: () {},
          ),
        ),
      ),
    ),
  );
}
