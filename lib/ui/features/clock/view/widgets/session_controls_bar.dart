import 'package:exam_clock/core/utils/exam_time_formatter.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_state.dart';
import 'package:material_ui/material_ui.dart';

/// Minimal session control bar displayed below the analog clock.
class SessionControlsBar extends StatelessWidget {
  const new({
    required this.selectedPreset,
    required this.status,
    required this.onOpenPresetsDrawer,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onStop,
    required this.onReset,
    super.key,
  });

  final ExamPreset? selectedPreset;
  final ExamClockSessionStatus status;
  final VoidCallback onOpenPresetsDrawer;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onStop;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);
    final preset = selectedPreset;

    if (preset == null) {
      return const SizedBox.shrink();
    }

    final startText = ExamTimeFormatter.formatHourMinute(
      preset.startTime.hour,
      preset.startTime.minute,
    );
    final endText = ExamTimeFormatter.formatHourMinute(
      preset.endTime.hour,
      preset.endTime.minute,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ActionChip(
          avatar: const Icon(Icons.menu, size: 18),
          label: Text('${preset.name}  $startText – $endText'),
          onPressed: onOpenPresetsDrawer,
        ),
        const SizedBox(height: AppSpacing.sm),
        _SessionActionButtons(
          status: status,
          onStart: onStart,
          onPause: onPause,
          onResume: onResume,
          onStop: onStop,
          onReset: onReset,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          translations.clock.tapToHideControls,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _SessionActionButtons extends StatelessWidget {
  const new({
    required this.status,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onStop,
    required this.onReset,
  });

  final ExamClockSessionStatus status;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onStop;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return switch (status) {
      ExamClockSessionStatus.idle => FilledButton.icon(
        onPressed: onStart,
        icon: const Icon(Icons.play_arrow),
        label: Text(translations.clock.start),
      ),
      ExamClockSessionStatus.running => Wrap(
        spacing: AppSpacing.sm,
        children: [
          FilledButton.tonalIcon(
            onPressed: onPause,
            icon: const Icon(Icons.pause),
            label: Text(translations.clock.pause),
          ),
          OutlinedButton.icon(
            onPressed: onStop,
            icon: const Icon(Icons.stop),
            label: Text(translations.clock.stop),
          ),
        ],
      ),
      ExamClockSessionStatus.paused => Wrap(
        spacing: AppSpacing.sm,
        children: [
          FilledButton.icon(
            onPressed: onResume,
            icon: const Icon(Icons.play_arrow),
            label: Text(translations.clock.resume),
          ),
          OutlinedButton.icon(
            onPressed: onStop,
            icon: const Icon(Icons.stop),
            label: Text(translations.clock.stop),
          ),
        ],
      ),
      ExamClockSessionStatus.completed => FilledButton.icon(
        onPressed: onReset,
        icon: const Icon(Icons.replay),
        label: Text(translations.clock.reset),
      ),
    };
  }
}
