import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_state.dart';
import 'package:material_ui/material_ui.dart';

/// Displays an unobtrusive banner when a reminder or exam completion triggers.
class ExamReminderBanner extends StatelessWidget {
  const new({required this.banner, required this.onDismiss, super.key});

  final ClockBannerEvent banner;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    final isCompleted = banner is ClockCompletedBanner;
    final message = switch (banner) {
      ClockReminderBanner(:final minutesRemaining, :final customLabel) =>
        (customLabel != null && customLabel.isNotEmpty)
            ? customLabel
            : translations.clock.reminderLastMinutes(minutes: minutesRemaining),
      ClockCompletedBanner() => translations.clock.examCompleted,
    };

    final containerColor = isCompleted
        ? theme.colorScheme.errorContainer
        : theme.colorScheme.primaryContainer;
    final foregroundColor = isCompleted
        ? theme.colorScheme.onErrorContainer
        : theme.colorScheme.onPrimaryContainer;

    return Material(
      color: containerColor,
      borderRadius: BorderRadius.circular(AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isCompleted ? Icons.alarm_on : Icons.notifications_active,
              color: foregroundColor,
            ),
            const SizedBox(width: AppSpacing.sm),
            Flexible(
              child: Text(
                message,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: foregroundColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            IconButton(
              onPressed: onDismiss,
              icon: Icon(Icons.close, color: foregroundColor),
              tooltip: translations.common.cancel,
            ),
          ],
        ),
      ),
    );
  }
}
