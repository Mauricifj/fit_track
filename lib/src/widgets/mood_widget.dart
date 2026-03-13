import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';
import '../models/models.dart';
import 'widgets.dart';

class MoodWidget extends StatelessWidget {
  const MoodWidget({
    super.key,
    required this.onMoodSelected,
    this.selectedMood,
  });

  final ValueChanged<Mood> onMoodSelected;
  final Mood? selectedMood;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: .spaceEvenly,
      runAlignment: .center,
      spacing: 8,
      runSpacing: 8,
      children: Mood.values.map((mood) {
        return MoodItem(
          mood: mood,
          isSelected: mood == selectedMood,
          onTap: () => onMoodSelected(mood),
        );
      }).toList(),
    );
  }
}

@Preview()
Widget previewMoodWidget() {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('pt'),
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const .all(AppSizes.paddingLg),
          child: MoodWidget(selectedMood: .happy, onMoodSelected: (mood) {}),
        ),
      ),
    ),
  );
}
