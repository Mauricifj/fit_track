import 'package:flutter/material.dart';

import '../core/core.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/viewmodels.dart';
import '../widgets/widgets.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({
    super.key,
    required this.viewModel,
    required this.onSaved,
  });

  final RegistrationViewModel viewModel;
  final VoidCallback onSaved;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  late TextEditingController _waterController;
  late TextEditingController _sleepController;

  @override
  void initState() {
    super.initState();
    _waterController = TextEditingController();
    _sleepController = TextEditingController();
  }

  @override
  void dispose() {
    _waterController.dispose();
    _sleepController.dispose();
    super.dispose();
  }

  String _resolveError(RegistrationError error, AppLocalizations l10n) {
    return switch (error) {
      .selectMood => l10n.errorSelectMood,
      .enterWater => l10n.errorEnterWater,
      .enterSleep => l10n.errorEnterSleep,
    };
  }

  Future<void> _onSave() async {
    final success = await widget.viewModel.saveRecord();
    if (success && mounted) {
      _waterController.clear();
      _sleepController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.registerSaveSuccess),
          behavior: .floating,
          shape: RoundedRectangleBorder(
            borderRadius: .circular(AppSizes.radiusSm),
          ),
        ),
      );
      widget.onSaved();
    }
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

        return SafeArea(
          child: SingleChildScrollView(
            padding: const .all(AppSizes.paddingLg),
            child: ResponsiveLayout(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  const SizedBox(height: AppSizes.paddingMd),
                  Text(
                    l10n.registerTitle,
                    style: textTheme.headlineLarge?.copyWith(
                      fontWeight: .w800,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingXs),
                  Text(
                    l10n.registerSubtitle,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (vm.hasExistingRecord) ...[
                    const SizedBox(height: AppSizes.paddingMd),
                    InfoBanner(message: l10n.registerExistingRecordWarning),
                  ],
                  const SizedBox(height: AppSizes.paddingXl),
                  _buildSectionLabel(
                    l10n.registerMoodLabel,
                    textTheme,
                    colorScheme,
                  ),
                  const SizedBox(height: AppSizes.paddingMd),
                  MoodWidget(
                    selectedMood: vm.selectedMood,
                    onMoodSelected: vm.selectMood,
                  ),
                  const SizedBox(height: AppSizes.paddingXl),
                  _buildSectionLabel(
                    l10n.registerWaterLabel,
                    textTheme,
                    colorScheme,
                  ),
                  const SizedBox(height: AppSizes.paddingSm),
                  _buildTextField(
                    controller: _waterController,
                    onChanged: (v) {
                      final parsed = int.tryParse(v);
                      if (parsed != null) vm.setWaterMl(parsed);
                    },
                    hintText: l10n.registerWaterHint,
                    suffixText: l10n.registerWaterUnit,
                    prefixIcon: Icons.water_drop_rounded,
                    keyboardType: .number,
                    colorScheme: colorScheme,
                  ),
                  const SizedBox(height: AppSizes.spacingMd),
                  _buildSectionLabel(
                    l10n.registerSleepLabel,
                    textTheme,
                    colorScheme,
                  ),
                  const SizedBox(height: AppSizes.paddingSm),
                  _buildTextField(
                    controller: _sleepController,
                    onChanged: (v) {
                      final parsed = double.tryParse(v);
                      if (parsed != null) vm.setSleepHours(parsed);
                    },
                    hintText: l10n.registerSleepHint,
                    suffixText: l10n.registerSleepUnit,
                    prefixIcon: Icons.bedtime_rounded,
                    keyboardType: const .numberWithOptions(decimal: true),
                    colorScheme: colorScheme,
                  ),
                  const SizedBox(height: AppSizes.spacingMd),
                  _buildSectionLabel(
                    l10n.registerExerciseLabel,
                    textTheme,
                    colorScheme,
                  ),
                  const SizedBox(height: AppSizes.paddingSm),
                  ...List.generate(vm.exercises.length, (index) {
                    return ExerciseRow(
                      key: ValueKey(index),
                      entry: vm.exercises[index],
                      onChanged: (entry) {
                        vm.updateExercise(index, entry);
                      },
                      onRemove: () => vm.removeExercise(index),
                    );
                  }),
                  const SizedBox(height: AppSizes.spacingSm),
                  OutlinedButton.icon(
                    onPressed: vm.canAddExercise ? vm.addExercise : null,
                    icon: const Icon(Icons.add_rounded),
                    label: Text(l10n.addExerciseButton),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(AppSizes.radiusMd),
                      ),
                    ),
                  ),
                  if (vm.error != null) ...[
                    const SizedBox(height: AppSizes.paddingMd),
                    Container(
                      width: .infinity,
                      padding: const .all(AppSizes.paddingSm),
                      decoration: BoxDecoration(
                        borderRadius: .circular(AppSizes.radiusSm),
                        color: colorScheme.errorContainer,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: colorScheme.onErrorContainer,
                            size: 20,
                          ),
                          const SizedBox(width: AppSizes.spacingSm),
                          Expanded(
                            child: Text(
                              _resolveError(vm.error!, l10n),
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onErrorContainer,
                                fontWeight: .w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSizes.paddingXl),
                  CustomButton(
                    label: l10n.registerSaveButton,
                    icon: Icons.save_rounded,
                    onPressed: _onSave,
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

  Widget _buildSectionLabel(
    String text,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    return Text(
      text,
      style: textTheme.titleMedium?.copyWith(
        fontWeight: .w600,
        color: colorScheme.onSurface,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
    required String hintText,
    required IconData prefixIcon,
    required ColorScheme colorScheme,
    String? suffixText,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        suffixText: suffixText,
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        border: OutlineInputBorder(
          borderRadius: .circular(AppSizes.radiusMd),
          borderSide: .none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(AppSizes.radiusMd),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        prefixIcon: Icon(prefixIcon),
      ),
    );
  }
}
