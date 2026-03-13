import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';

class InfoBanner extends StatelessWidget {
  const InfoBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: .infinity,
      padding: const .all(AppSizes.paddingSm),
      decoration: BoxDecoration(
        borderRadius: .circular(AppSizes.radiusSm),
        color: colorScheme.primaryContainer,
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: colorScheme.onPrimaryContainer,
            size: 20,
          ),
          const SizedBox(width: AppSizes.spacingSm),
          Expanded(
            child: Text(
              message,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onPrimaryContainer,
                fontWeight: .w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

@Preview()
Widget previewInfoBanner() {
  return const Scaffold(
    body: Center(
      child: Padding(
        padding: .all(AppSizes.paddingLg),
        child: InfoBanner(message: 'Você já registrou suas atividades hoje!'),
      ),
    ),
  );
}
