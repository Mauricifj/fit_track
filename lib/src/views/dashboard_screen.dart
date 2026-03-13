import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/viewmodels.dart';
import '../widgets/widgets.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.viewModel,
    required this.onNavigateToRegister,
  });

  final DashboardViewModel viewModel;
  final VoidCallback onNavigateToRegister;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadDashboard();
  }

  String _getGreeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n.greetingMorning;
    if (hour < 18) return l10n.greetingAfternoon;
    return l10n.greetingEvening;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final today = vm.todayRecord;

        return SafeArea(
          child: SingleChildScrollView(
            padding: const .all(AppSizes.paddingLg),
            child: ResponsiveLayout(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  if (kDebugMode)
                    Align(
                      alignment: .centerRight,
                      child: IconButton(
                        icon: const Icon(Icons.settings_rounded),
                        onPressed: () => context.push(AppRoutes.settings),
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  const SizedBox(height: AppSizes.spacingXs),
                  Text(
                    _getGreeting(l10n),
                    style: textTheme.headlineLarge?.copyWith(
                      fontWeight: .w800,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingXs),
                  Text(
                    l10n.greetingSubtitle,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingXl),
                  if (today != null)
                    TodayRecordSection(record: today, viewModel: vm)
                  else
                    const EmptyDashboardCard(),
                  const SizedBox(height: AppSizes.paddingXl),
                  CustomButton(
                    label: today != null ? l10n.ctaUpdate : l10n.ctaRegister,
                    icon: Icons.add_rounded,
                    onPressed: widget.onNavigateToRegister,
                  ),
                  const SizedBox(height: AppSizes.paddingLg),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
