import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/routing/app_router.gr.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:exam_clock/ui/core/utils/failure_message_mapper.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_cubit.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_state.dart';
import 'package:exam_clock/ui/features/presets/view/widgets/preset_drawer_tile.dart';
import 'package:exam_clock/ui/features/presets/view/widgets/preset_preview_card.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/presets_cubit.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/presets_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Drawer menu hosting the pinned selected preset preview header, followed by
/// a scrollable list of custom & official presets and drawer action buttons.
class ExamPresetsDrawer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    return BlocListener<PresetsCubit, PresetsState>(
      listener: (context, state) {
        if (state is PresetsLoaded && state.actionFailure != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                FailureMessageMapper.map(state.actionFailure!, translations),
              ),
            ),
          );
        }
      },
      child: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.sm,
                ),
                child: Text(
                  translations.presets.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              BlocSelector<ClockCubit, ClockState, ExamPreset?>(
                selector: (state) => state.selectedPreset,
                builder: (context, selectedPreset) {
                  if (selectedPreset == null) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: PresetPreviewCard(preset: selectedPreset),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              const Divider(height: 1),
              Expanded(
                child: ClipRect(
                  child: Material(
                    type: MaterialType.transparency,
                    child: BlocBuilder<PresetsCubit, PresetsState>(
                      builder: (context, presetsState) {
                        return BlocSelector<ClockCubit, ClockState, String?>(
                          selector: (clockState) =>
                              clockState.selectedPreset?.id,
                          builder: (context, selectedPresetId) {
                            return switch (presetsState) {
                              PresetsLoading() => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              PresetsFailure(:final failure) => Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        FailureMessageMapper.map(
                                          failure,
                                          translations,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: AppSpacing.md),
                                      FilledButton(
                                        onPressed: () => unawaited(
                                          context
                                              .read<PresetsCubit>()
                                              .loadPresets(),
                                        ),
                                        child: Text(translations.common.retry),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              PresetsLoaded(
                                :final officialPresets,
                                :final customPresets,
                              ) =>
                                _DrawerPresetsList(
                                  officialPresets: officialPresets,
                                  customPresets: customPresets,
                                  selectedPresetId: selectedPresetId,
                                  onSelect: (preset) =>
                                      _handleSelectPreset(context, preset),
                                  onEdit: (preset) =>
                                      _openEditor(context, preset: preset),
                                  onDelete: (preset) =>
                                      _confirmDelete(context, preset),
                                  onCreateNew: () => _openEditor(context),
                                  onOpenHistory: () => unawaited(
                                    context.router.push(const HistoryRoute()),
                                  ),
                                  onOpenSettings: () => unawaited(
                                    context.router.push(const SettingsRoute()),
                                  ),
                                ),
                            };
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleSelectPreset(
    BuildContext context,
    ExamPreset preset,
  ) async {
    final clockCubit = context.read<ClockCubit>();
    if (clockCubit.state.selectedPreset?.id == preset.id) {
      return;
    }

    if (clockCubit.hasActiveSession) {
      final translations = Translations.of(context);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(translations.presets.switchActiveTitle),
          content: Text(
            translations.presets.switchActiveMessage(name: preset.name),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(translations.common.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(translations.presets.switchConfirm),
            ),
          ],
        ),
      );

      if (!context.mounted || confirmed != true) {
        return;
      }
    }

    await clockCubit.selectPreset(preset);
  }

  Future<void> _openEditor(BuildContext context, {ExamPreset? preset}) async {
    final presetsCubit = context.read<PresetsCubit>();
    final clockCubit = context.read<ClockCubit>();

    final saved = await context.router.push<bool>(
      PresetEditorRoute(initialPreset: preset),
    );
    if (!context.mounted || saved != true) {
      return;
    }

    final updatedList = await presetsCubit.loadPresets();
    if (updatedList != null) {
      await clockCubit.syncWithAvailablePresets(updatedList);
    }
  }

  Future<void> _confirmDelete(BuildContext context, ExamPreset preset) async {
    final translations = Translations.of(context);
    final presetsCubit = context.read<PresetsCubit>();
    final clockCubit = context.read<ClockCubit>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(translations.presets.deleteTitle),
        content: Text(translations.presets.deleteMessage(name: preset.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(translations.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(translations.common.delete),
          ),
        ],
      ),
    );

    if (!context.mounted || confirmed != true) {
      return;
    }

    final updatedList = await presetsCubit.deletePreset(preset);
    if (updatedList != null) {
      await clockCubit.syncWithAvailablePresets(updatedList);
    }
  }
}

class _DrawerPresetsList extends StatelessWidget {
  const new({
    required this.officialPresets,
    required this.customPresets,
    required this.selectedPresetId,
    required this.onSelect,
    required this.onEdit,
    required this.onDelete,
    required this.onCreateNew,
    required this.onOpenHistory,
    required this.onOpenSettings,
  });

  final List<ExamPreset> officialPresets;
  final List<ExamPreset> customPresets;
  final String? selectedPresetId;
  final ValueChanged<ExamPreset> onSelect;
  final ValueChanged<ExamPreset> onEdit;
  final ValueChanged<ExamPreset> onDelete;
  final VoidCallback onCreateNew;
  final VoidCallback onOpenHistory;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.sm),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Text(
            translations.presets.customSection,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        if (customPresets.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: Text(
              translations.presets.emptyCustom,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          ...customPresets.map(
            (preset) => PresetDrawerTile(
              preset: preset,
              isSelected: preset.id == selectedPresetId,
              onTap: () => onSelect(preset),
              onEdit: () => onEdit(preset),
              onDelete: () => onDelete(preset),
            ),
          ),
        const SizedBox(height: AppSpacing.sm),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Text(
            translations.presets.officialSection,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ...officialPresets.map(
          (preset) => PresetDrawerTile(
            preset: preset,
            isSelected: preset.id == selectedPresetId,
            onTap: () => onSelect(preset),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.xs,
          ),
          child: FilledButton.icon(
            onPressed: onCreateNew,
            icon: const Icon(Icons.add),
            label: Text(translations.presets.createNew),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: TextButton.icon(
                onPressed: onOpenHistory,
                icon: const Icon(Icons.history),
                label: Text(translations.history.title),
              ),
            ),
            Expanded(
              child: TextButton.icon(
                onPressed: onOpenSettings,
                icon: const Icon(Icons.settings),
                label: Text(translations.settings.title),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
