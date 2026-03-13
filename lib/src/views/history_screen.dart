import 'package:flutter/material.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/history_viewmodel.dart';
import '../widgets/widgets.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
    required this.viewModel,
    required this.onNavigateToRegister,
  });

  final HistoryViewModel viewModel;
  final VoidCallback onNavigateToRegister;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadRecords();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final records = widget.viewModel.records;

        return SafeArea(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              ResponsiveLayout(
                child: Padding(
                  padding: const .fromLTRB(
                    AppSizes.paddingLg,
                    AppSizes.paddingXxl,
                    AppSizes.paddingLg,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        l10n.historyTitle,
                        style: textTheme.headlineLarge?.copyWith(
                          fontWeight: .w800,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSizes.spacingXs),
                      Text(
                        records.isEmpty
                            ? l10n.historyEmpty
                            : l10n.historyCount(records.length),
                        style: textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSizes.spacingMd),
                    ],
                  ),
                ),
              ),
              if (records.isEmpty)
                Expanded(
                  child: ResponsiveLayout(
                    child: Center(
                      child: Padding(
                        padding: const .all(AppSizes.paddingXxl),
                        child: Column(
                          mainAxisSize: .min,
                          children: [
                            Icon(
                              Icons.history_rounded,
                              size: 72,
                              color: colorScheme.onSurfaceVariant.withValues(
                                alpha: 0.3,
                              ),
                            ),
                            const SizedBox(height: AppSizes.paddingMd),
                            Text(
                              l10n.historyEmptyTitle,
                              style: textTheme.titleMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: AppSizes.spacingSm),
                            Text(
                              l10n.historyEmptySubtitle,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                              textAlign: .center,
                            ),
                            const SizedBox(height: AppSizes.paddingXl),
                            CustomButton(
                              label: l10n.ctaRegister,
                              icon: Icons.add_rounded,
                              onPressed: widget.onNavigateToRegister,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              else
                Expanded(
                  child: SingleChildScrollView(
                    child: ResponsiveLayout(
                      child: Padding(
                        padding: const .fromLTRB(
                          AppSizes.paddingLg,
                          0,
                          AppSizes.paddingLg,
                          AppSizes.paddingLg,
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final width = constraints.maxWidth;
                            final crossAxisCount = (width / 400).floor().clamp(
                              1,
                              3,
                            );
                            final itemWidth =
                                (width -
                                    (crossAxisCount - 1) * AppSizes.paddingMd) /
                                crossAxisCount;

                            return Wrap(
                              spacing: AppSizes.paddingMd,
                              runSpacing: AppSizes.paddingMd,
                              children: records
                                  .map(
                                    (record) => SizedBox(
                                      width: itemWidth,
                                      child: RegistrationCard(record: record),
                                    ),
                                  )
                                  .toList(),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
