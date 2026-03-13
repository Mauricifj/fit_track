import 'package:flutter/material.dart';

import '../core/core.dart';

enum Mood {
  happy(emoji: '😄', color: AppColors.moodHappy, scale: 5),
  good(emoji: '🙂', color: AppColors.moodGood, scale: 4),
  neutral(emoji: '😐', color: AppColors.moodNeutral, scale: 3),
  sad(emoji: '😢', color: AppColors.moodSad, scale: 2),
  awful(emoji: '😩', color: AppColors.moodAwful, scale: 1);

  const Mood({required this.emoji, required this.color, required this.scale});

  final String emoji;
  final Color color;
  final int scale;
}
