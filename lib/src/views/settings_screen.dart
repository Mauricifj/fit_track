import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/core.dart';
import '../viewmodels/viewmodels.dart';
import '../widgets/widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.viewModel,
    required this.onDataChanged,
  });

  final RegistrationViewModel viewModel;
  final VoidCallback onDataChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings & Debug'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const .all(AppSizes.paddingLg),
        children: [
          ResponsiveLayout(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Debug Tools',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: .bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: AppSizes.paddingMd),
                Card(
                  clipBehavior: .antiAlias,
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.auto_awesome_rounded),
                        title: const Text('Seed Demo Data'),
                        subtitle: const Text(
                          'Generates 10 days of mock records',
                        ),
                        onTap: () async {
                          await viewModel.seedDemoData();
                          onDataChanged();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Demo data seeded!'),
                              ),
                            );
                          }
                        },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(
                          Icons.delete_sweep_rounded,
                          color: colorScheme.error,
                        ),
                        title: Text(
                          'Clear All Data',
                          style: TextStyle(color: colorScheme.error),
                        ),
                        subtitle: const Text('Wipes the entire database'),
                        onTap: () async {
                          final confirmed = await _showConfirmDialog(context);
                          if (confirmed == true) {
                            await viewModel.resetData();
                            onDataChanged();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('All data cleared!'),
                                ),
                              );
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.paddingXl),
                Center(
                  child: Text(
                    'FitTrack v1.0.0 (Demo)',
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant.withValues(
                        alpha: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showConfirmDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data?'),
        content: const Text(
          'This action cannot be undone. All your records will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Clear Everything'),
          ),
        ],
      ),
    );
  }
}
