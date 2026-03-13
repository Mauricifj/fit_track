import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:intl/intl.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n_extensions.dart';
import '../models/models.dart';
import 'widgets.dart';

class RegistrationCard extends StatelessWidget {
  const RegistrationCard({super.key, required this.record});

  final DailyRecord record;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat('dd/MM/yyyy', locale);

    return Container(
      margin: const .only(bottom: AppSizes.paddingSm),
      decoration: BoxDecoration(
        borderRadius: .circular(AppSizes.radiusLg),
        color: colorScheme.surface,
        border: .all(
          color: record.mood.color.withValues(alpha: 0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: record.mood.color.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const .all(AppSizes.paddingMd),
        child: Row(
          crossAxisAlignment: .start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: .circle,
                color: record.mood.color.withValues(alpha: 0.15),
              ),
              child: Center(
                child: Text(
                  record.mood.emoji,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
            ),
            const SizedBox(width: AppSizes.paddingMd),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    dateFormat.format(record.date),
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingSm),
                  Text(
                    l10n.todayMood(record.mood.label(l10n)),
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: .w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingSm),
                  Row(
                    children: [
                      Icon(
                        Icons.water_drop_rounded,
                        size: 14,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSizes.spacingXxs),
                      Text(
                        '${record.waterMl} ml',
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(width: AppSizes.spacingSm),
                      Icon(
                        Icons.bedtime_rounded,
                        size: 14,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSizes.spacingXxs),
                      Text(
                        '${record.sleepHours.toStringAsFixed(1)} h',
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (record.exercises.isNotEmpty) ...[
                        const SizedBox(width: AppSizes.spacingSm),
                        Icon(
                          Icons.fitness_center_rounded,
                          size: 14,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: AppSizes.spacingXxs),
                        Expanded(
                          child: Text(
                            l10n.dashboardExerciseCount(
                              record.exercises.length,
                            ),
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            overflow: .ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (record.exercises.isNotEmpty) ...[
                    const SizedBox(height: AppSizes.spacingS),
                    Column(
                      crossAxisAlignment: .start,
                      children: record.exercises
                          .map(
                            (e) => Padding(
                              padding: const .only(bottom: AppSizes.spacingXxs),
                              child: ExerciseListItem(
                                exercise: e,
                                compact: true,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

@Preview()
Widget previewRegistrationCard() {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('pt'),
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const .all(AppSizes.paddingLg),
          child: RegistrationCard(
            record: DailyRecord(
              id: '1',
              date: .now(),
              mood: .happy,
              waterMl: 2000,
              sleepHours: 8.5,
              exercises: [
                const ExerciseEntry(type: .running, duration: .min30),
                const ExerciseEntry(type: .yoga, duration: .min60),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
