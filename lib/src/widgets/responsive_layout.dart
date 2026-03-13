import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../core/core.dart';

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.child,
    this.padding = .zero,
    this.useMaxConstraint = true,
    this.alignment = .topCenter,
  });

  final Widget child;
  final EdgeInsets padding;
  final bool useMaxConstraint;
  final Alignment alignment;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 600 &&
      MediaQuery.sizeOf(context).width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 1024;

  @override
  Widget build(BuildContext context) {
    if (!useMaxConstraint) {
      return Padding(padding: padding, child: child);
    }

    return Align(
      alignment: alignment,
      child: Container(
        width: .infinity,
        constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
        padding: padding,
        child: child,
      ),
    );
  }
}

@Preview()
Widget previewResponsiveLayout() {
  return const Scaffold(
    body: ResponsiveLayout(
      padding: .all(AppSizes.paddingLg),
      child: Card(
        child: Padding(
          padding: .all(AppSizes.paddingLg),
          child: Text('Content follows max width constraints on large screens'),
        ),
      ),
    ),
  );
}
