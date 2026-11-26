import 'package:exam_clock/core/utils/exam_time_formatter.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Pinned preview panel displaying full details of the currently selected
/// exam preset inside the drawer.
class PresetPreviewCard extends StatelessWidget {
  const new({required this.preset, super.key});

  final ExamPreset preset;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    final startText = ExamTimeFormatter.formatHourMinute(
      preset.startTime.hour,
      preset.startTime.minute,
    );
    final endText = ExamTimeFormatter.formatHourMinute(
      preset.endTime.hour,
      preset.endTime.minute,
    );
    final split = ExamTimeFormatter.splitHoursMinutes(preset.duration);
    final durationText = _formatDuration(
      split.hours,
      split.minutes,
      translations,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            translations.presets.selectedPreviewTitle,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(
                child: Text(
                  preset.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (preset.isOfficial) ...[
                const SizedBox(width: AppSpacing.xs),
                _OfficialTag(label: translations.presets.officialBadge),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: _PreviewMetric(
                  label: translations.presetEditor.startTime,
                  value: startText,
                ),
              ),
              Expanded(
                child: _PreviewMetric(
                  label: translations.presetEditor.endTime,
                  value: endText,
                ),
              ),
              Expanded(
                child: _PreviewMetric(
                  label: translations.presetEditor.durationLabel,
                  value: durationText,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (preset.reminders.isEmpty)
            Text(
              translations.presets.noReminders,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          else
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: preset.reminders
                  .map(
                    (reminder) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        reminder.customLabel ??
                            translations.presetEditor.reminderLabel(
                              minutes: reminder.minutesBeforeEnd,
                            ),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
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

class _PreviewMetric extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _OfficialTag extends StatelessWidget {
  const new({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
