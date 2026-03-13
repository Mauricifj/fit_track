import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';

class HealthChip extends StatelessWidget {
  const HealthChip({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(
        horizontal: AppSizes.paddingXs,
        vertical: AppSizes.spacingXs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: .circular(AppSizes.radiusSm),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: AppSizes.spacingXs),
          Flexible(
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: color, fontWeight: .w600),
              overflow: .ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

@Preview()
Widget previewHealthChip() {
  return const Scaffold(
    body: Center(
      child: HealthChip(
        icon: Icons.water_drop_rounded,
        label: '250ml',
        color: Colors.blue,
      ),
    ),
  );
}
