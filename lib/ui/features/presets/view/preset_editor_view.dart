import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:exam_clock/core/utils/exam_time_formatter.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:exam_clock/ui/core/utils/failure_message_mapper.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/preset_editor_cubit.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/preset_editor_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation widget for creating or editing an exam preset.
class PresetEditorView extends StatefulWidget {
  const new({super.key});

  @override
  State<PresetEditorView> createState() => _PresetEditorViewState();
}

class _PresetEditorViewState extends State<PresetEditorView> {
  static const List<int> _quickReminderMinutes = [30, 15, 10, 5];

  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: context.read<PresetEditorCubit>().state.name,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return BlocListener<PresetEditorCubit, PresetEditorState>(
      listenWhen: (previous, current) =>
          previous.isSaved != current.isSaved ||
          (previous.failure != current.failure && current.failure != null),
      listener: (context, state) {
        if (state.isSaved) {
          unawaited(context.router.maybePop(true));
          return;
        }
        final failure = state.failure;
        if (failure != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(FailureMessageMapper.map(failure, translations)),
            ),
          );
        }
      },
      child: BlocBuilder<PresetEditorCubit, PresetEditorState>(
        builder: (context, state) {
          final cubit = context.read<PresetEditorCubit>();
          final durationMinutes =
              state.endTime.totalMinutes - state.startTime.totalMinutes;
          final isDurationValid = durationMinutes > 0;
          final split = ExamTimeFormatter.splitHoursMinutes(
            Duration(minutes: isDurationValid ? durationMinutes : 0),
          );

          return Scaffold(
            appBar: AppBar(
              title: Text(
                state.isEditing
                    ? translations.presetEditor.editTitle
                    : translations.presetEditor.createTitle,
              ),
              actions: [
                TextButton(
                  onPressed: state.isSaving
                      ? null
                      : () => unawaited(cubit.save()),
                  child: Text(translations.common.save),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: translations.presetEditor.nameLabel,
                    hintText: translations.presetEditor.nameHint,
                    border: const OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.done,
                  onChanged: cubit.setName,
                ),
                const SizedBox(height: AppSpacing.md),
                _TimePickerRow(
                  label: translations.presetEditor.startTime,
                  time: state.startTime,
                  onTap: () => _pickTime(
                    context,
                    initial: state.startTime,
                    onSelected: cubit.setStartTime,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                _TimePickerRow(
                  label: translations.presetEditor.endTime,
                  time: state.endTime,
                  onTap: () => _pickTime(
                    context,
                    initial: state.endTime,
                    onSelected: cubit.setEndTime,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  isDurationValid
                      ? () {
                          final formatted = _formatDuration(
                            split.hours,
                            split.minutes,
                            translations,
                          );
                          return '${translations.presetEditor.durationLabel}: '
                              '$formatted';
                        }()
                      : translations.presetEditor.invalidEndTime,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDurationValid
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.error,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  translations.presetEditor.remindersSection,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    ...state.reminders.map(
                      (reminder) => InputChip(
                        label: Text(
                          translations.presetEditor.reminderLabel(
                            minutes: reminder.minutesBeforeEnd,
                          ),
                        ),
                        onDeleted: () => cubit.removeReminder(reminder.id),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  translations.presetEditor.quickAdd,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    ..._quickReminderMinutes.map(
                      (minutes) => ActionChip(
                        label: Text(
                          translations.presetEditor.reminderLabel(
                            minutes: minutes,
                          ),
                        ),
                        onPressed: () => cubit.addReminder(minutes),
                      ),
                    ),
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 18),
                      label: Text(translations.presetEditor.addCustomReminder),
                      onPressed: () => _showCustomReminderDialog(context),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _pickTime(
    BuildContext context, {
    required ExamTime initial,
    required ValueChanged<ExamTime> onSelected,
  }) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: initial.hour, minute: initial.minute),
    );
    if (!context.mounted || picked == null) {
      return;
    }
    onSelected(ExamTime(hour: picked.hour, minute: picked.minute));
  }

  Future<void> _showCustomReminderDialog(BuildContext context) async {
    final translations = Translations.of(context);
    final cubit = context.read<PresetEditorCubit>();
    final controller = TextEditingController();

    final minutes = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(translations.presetEditor.customReminderTitle),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: InputDecoration(
            hintText: translations.presetEditor.customReminderHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(translations.common.cancel),
          ),
          FilledButton(
            onPressed: () {
              final parsed = int.tryParse(controller.text.trim());
              Navigator.of(dialogContext).pop(parsed);
            },
            child: Text(translations.common.confirm),
          ),
        ],
      ),
    );

    controller.dispose();
    if (!context.mounted || minutes == null || minutes <= 0) {
      return;
    }
    cubit.addReminder(minutes);
  }

  String _formatDuration(int hours, int minutes, Translations translations) {
    if (hours > 0 && minutes > 0) {
      return translations.common.hoursMinutes(hours: hours, minutes: minutes);
    }
    if (hours > 0) {
      return translations.common.hoursShort(hours: hours);
    }
    return translations.common.minutesShort(minutes: minutes);
  }
}

class _TimePickerRow extends StatelessWidget {
  const new({required this.label, required this.time, required this.onTap});

  final String label;
  final ExamTime time;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      title: Text(label),
      trailing: Text(
        ExamTimeFormatter.formatHourMinute(time.hour, time.minute),
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontWeight: FontWeight.w600),
      ),
      onTap: onTap,
    );
  }
}
