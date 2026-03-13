import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';

class GoalProgressBar extends StatelessWidget {
  const GoalProgressBar({
    super.key,
    required this.label,
    required this.progress,
    required this.color,
    required this.l10n,
  });

  final String label;
  final double progress;
  final Color color;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              l10n.dashboardGoalProgress((progress * 100).toInt()),
              style: textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: .circular(AppSizes.radiusSm),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: color.withValues(alpha: 0.1),
            color: color,
            minHeight: 6,
          ),
        ),
      ],
    );
  }
}

@Preview()
Widget previewGoalProgressBar() {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('pt'),
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const .all(AppSizes.paddingLg),
          child: Builder(
            builder: (context) {
              return GoalProgressBar(
                label: 'Água',
                progress: 0.75,
                color: Colors.blue,
                l10n: AppLocalizations.of(context)!,
              );
            },
          ),
        ),
      ),
    ),
  );
}
