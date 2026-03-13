import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';

class EmptyDashboardCard extends StatelessWidget {
  const EmptyDashboardCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: .infinity,
      padding: const .all(AppSizes.paddingXl),
      decoration: BoxDecoration(
        borderRadius: .circular(AppSizes.radiusXl),
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        border: .all(color: colorScheme.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.sentiment_neutral_rounded,
            size: 56,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
          ),
          const SizedBox(height: AppSizes.paddingSm),
          Text(
            l10n.emptyDashboardTitle,
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSizes.spacingXs),
          Text(
            l10n.emptyDashboardSubtitle,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

@Preview()
Widget previewEmptyDashboardCard() {
  return const MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: Locale('pt'),
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: .all(AppSizes.paddingLg),
          child: EmptyDashboardCard(),
        ),
      ),
    ),
  );
}
