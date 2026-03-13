import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n_extensions.dart';
import '../models/models.dart';

class MoodItem extends StatelessWidget {
  const MoodItem({
    super.key,
    required this.mood,
    required this.isSelected,
    required this.onTap,
  });

  final Mood mood;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final labelColor = isSelected ? mood.color : colorScheme.onSurfaceVariant;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: AppSizes.moodItemSize,
        height: AppSizes.moodItemSize,
        child: AnimatedContainer(
          duration: AppDurations.standard,
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            shape: .circle,
            color: isSelected
                ? mood.color.withValues(alpha: 0.2)
                : colorScheme.surfaceContainerHighest,
            border: .all(
              color: isSelected ? mood.color : Colors.transparent,
              width: isSelected ? 3 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? mood.color.withValues(alpha: 0.4)
                    : Colors.transparent,
                blurRadius: isSelected ? 16 : 0,
                offset: isSelected ? const Offset(0, 4) : .zero,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              AnimatedDefaultTextStyle(
                duration: AppDurations.standard,
                style: TextStyle(
                  fontSize: isSelected
                      ? AppSizes.moodEmojiSelectedSize
                      : AppSizes.moodEmojiSize,
                ),
                child: Text(mood.emoji),
              ),
              Padding(
                padding: const .only(top: AppSizes.spacingXxs),
                child: AnimatedDefaultTextStyle(
                  duration: AppDurations.standard,
                  style: Theme.of(context).textTheme.labelSmall!.copyWith(
                    color: labelColor,
                    fontWeight: isSelected ? .w700 : .w500,
                  ),
                  child: Text(mood.label(AppLocalizations.of(context)!)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

@Preview()
Widget previewMoodItem() {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('pt'),
    home: Scaffold(
      body: Center(
        child: MoodItem(mood: .happy, isSelected: false, onTap: () {}),
      ),
    ),
  );
}

@Preview()
Widget previewMoodItemSelected() {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('pt'),
    home: Scaffold(
      body: Center(
        child: MoodItem(mood: .happy, isSelected: true, onTap: () {}),
      ),
    ),
  );
}
