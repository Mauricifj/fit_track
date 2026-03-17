import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';
import '../helpers/helpers.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n_extensions.dart';
import '../models/models.dart';
import '../services/services.dart';
import '../viewmodels/viewmodels.dart';
import 'widgets.dart';

class TodayRecordSection extends StatelessWidget {
  const TodayRecordSection({
    super.key,
    required this.record,
    required this.viewModel,
  });

  final DailyRecord record;
  final DashboardViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: .infinity,
      padding: const .all(AppSizes.spacingMd),
      decoration: BoxDecoration(
        borderRadius: .circular(AppSizes.radiusXl),
        gradient: LinearGradient(
          colors: [
            record.mood.color.withValues(alpha: 0.15),
            record.mood.color.withValues(alpha: 0.05),
          ],
          begin: .topLeft,
          end: .bottomRight,
        ),
        border: .all(color: record.mood.color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Text(
            record.mood.emoji,
            style: const TextStyle(fontSize: AppSizes.dashboardEmojiSize),
          ),
          const SizedBox(height: AppSizes.spacingSm),
          Text(
            l10n.todayMood(record.mood.label(l10n)),
            style: textTheme.titleMedium?.copyWith(
              fontWeight: .w600,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSizes.spacingSm),
          Align(
            alignment: .centerLeft,
            child: Text(
              l10n.dashboardDailyGoals,
              style: textTheme.labelLarge?.copyWith(
                fontWeight: .bold,
                color: colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(height: AppSizes.spacingSm),
          GoalProgressBar(
            label: l10n.registerWaterLabel,
            progress: viewModel.waterProgress,
            color: Colors.blue,
            l10n: l10n,
          ),
          const SizedBox(height: AppSizes.spacingXs),
          GoalProgressBar(
            label: l10n.registerSleepLabel,
            progress: viewModel.sleepProgress,
            color: Colors.indigo,
            l10n: l10n,
          ),
          const SizedBox(height: AppSizes.spacingXs),
          GoalProgressBar(
            label: l10n.registerExerciseLabel,
            progress: viewModel.exerciseProgress,
            color: Colors.orange,
            l10n: l10n,
          ),
          const SizedBox(height: AppSizes.paddingMd),
          Wrap(
            spacing: AppSizes.paddingSm,
            runSpacing: AppSizes.spacingXs,
            alignment: .center,
            children: [
              HealthChip(
                icon: Icons.favorite_rounded,
                label: l10n.dashboardMoodScale(record.mood.scale),
                color: record.mood.color,
              ),
              HealthChip(
                icon: Icons.water_drop_rounded,
                label: l10n.dashboardWater(record.waterMl),
                color: Colors.blue,
              ),
              HealthChip(
                icon: Icons.bedtime_rounded,
                label: l10n.dashboardSleep(
                  record.sleepHours.toStringAsFixed(1),
                ),
                color: Colors.indigo,
              ),
              if (record.exercises.isNotEmpty)
                HealthChip(
                  icon: Icons.fitness_center_rounded,
                  label: l10n.dashboardExerciseCount(record.exercises.length),
                  color: Colors.orange,
                ),
            ],
          ),
          if (record.exercises.isNotEmpty) ...[
            const SizedBox(height: AppSizes.paddingMd),
            Align(
              alignment: .centerLeft,
              child: Column(
                crossAxisAlignment: .start,
                children: record.exercises
                    .map(
                      (e) => Padding(
                        padding: const .only(bottom: AppSizes.spacingXs),
                        child: ExerciseListItem(exercise: e),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

final record = DailyRecord(
  id: '1',
  date: .now(),
  mood: .happy,
  waterMl: 1500,
  sleepHours: 7.0,
  exercises: [const ExerciseEntry(type: .walking, duration: .min30)],
);

class MockDailyRecordService extends DailyRecordService {
  MockDailyRecordService() : super(box: FakeBox());

  @override
  DailyRecord? getRecordByDate(DateTime date) => record;
}

@Preview()
Widget previewTodayRecordSection() {
  final vm = DashboardViewModel(service: MockDailyRecordService());
  vm.loadDashboard();

  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('pt'),
    home: Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const .all(AppSizes.paddingLg),
          child: TodayRecordSection(record: record, viewModel: vm),
        ),
      ),
    ),
  );
}
