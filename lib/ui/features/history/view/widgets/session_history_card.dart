import 'package:exam_clock/core/utils/exam_time_formatter.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Card displaying a recorded exam session with a permanent delete action.
class SessionHistoryCard extends StatelessWidget {
  const new({required this.record, required this.onDelete, super.key});

  final ExamSessionRecord record;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    final isCompleted = record.status == ExamSessionStatus.completed;
    final startText = ExamTimeFormatter.formatHourMinute(
      record.plannedStartTime.hour,
      record.plannedStartTime.minute,
    );
    final endText = ExamTimeFormatter.formatHourMinute(
      record.plannedEndTime.hour,
      record.plannedEndTime.minute,
    );
    final window = '$startText – $endText';
    final elapsed = ExamTimeFormatter.formatElapsed(record.actualElapsed);

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          record.presetName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Chip(
                        label: Text(
                          isCompleted
                              ? translations.history.statusCompleted
                              : translations.history.statusStoppedEarly,
                        ),
                        backgroundColor: isCompleted
                            ? theme.colorScheme.primaryContainer
                            : theme.colorScheme.surfaceContainerHighest,
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    ExamTimeFormatter.formatDateTime(record.startedAt),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${translations.history.plannedLabel(window: window)}  •  '
                    '${translations.history.elapsedLabel(elapsed: elapsed)}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onDelete,
              icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
              tooltip: translations.common.delete,
            ),
          ],
        ),
      ),
    );
  }
}
