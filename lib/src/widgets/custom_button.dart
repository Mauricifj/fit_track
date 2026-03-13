import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isExpanded = true,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isExpanded;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.quick,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) => _controller.forward();

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() => _controller.reverse();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(scale: _scaleAnimation.value, child: child);
      },
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: Container(
          width: widget.isExpanded ? .infinity : null,
          padding: const .symmetric(
            horizontal: AppSizes.paddingXl,
            vertical: AppSizes.paddingMd,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [colorScheme.primary, colorScheme.tertiary],
              begin: .topLeft,
              end: .bottomRight,
            ),
            borderRadius: .circular(AppSizes.radiusLg),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: colorScheme.tertiary.withValues(alpha: 0.2),
                blurRadius: 40,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: widget.isExpanded ? .max : .min,
            mainAxisAlignment: .center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: colorScheme.onPrimary),
                const SizedBox(width: AppSizes.paddingSm),
              ],
              Text(
                widget.label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colorScheme.onPrimary,
                  fontWeight: .w600,
                  letterSpacing: 0.5,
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
Widget previewCustomButton() {
  return Scaffold(
    body: Center(
      child: Padding(
        padding: const .all(AppSizes.paddingLg),
        child: CustomButton(label: 'Primary Button', onPressed: () {}),
      ),
    ),
  );
}

@Preview()
Widget previewCustomButtonWithIcon() {
  return Scaffold(
    body: Center(
      child: Padding(
        padding: const .all(AppSizes.paddingLg),
        child: CustomButton(
          label: 'Button with Icon',
          icon: Icons.add,
          onPressed: () {},
        ),
      ),
    ),
  );
}
