import 'dart:async';

import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:exam_clock/ui/core/utils/failure_message_mapper.dart';
import 'package:exam_clock/ui/features/clock/view/widgets/exam_reminder_banner.dart';
import 'package:exam_clock/ui/features/clock/view/widgets/osym_analog_clock.dart';
import 'package:exam_clock/ui/features/clock/view/widgets/session_controls_bar.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_cubit.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_state.dart';
import 'package:exam_clock/ui/features/presets/view/widgets/exam_presets_drawer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation widget for the Clock screen with the integrated Presets drawer.
class ClockView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return BlocListener<ClockCubit, ClockState>(
      listenWhen: (previous, current) =>
          previous.failure != current.failure && current.failure != null,
      listener: (context, state) {
        final failure = state.failure;
        if (failure == null) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(FailureMessageMapper.map(failure, translations)),
          ),
        );
      },
      child: BlocSelector<ClockCubit, ClockState, bool>(
        selector: (state) => state.controlsVisible,
        builder: (context, controlsVisible) {
          return Scaffold(
            drawer: const ExamPresetsDrawer(),
            appBar: controlsVisible
                ? AppBar(
                    centerTitle: true,
                    title: Text(translations.clock.title),
                  )
                : null,
            body: SafeArea(
              child: Builder(
                builder: (scaffoldContext) => _ClockBody(
                  controlsVisible: controlsVisible,
                  onOpenPresetsDrawer: () =>
                      Scaffold.of(scaffoldContext).openDrawer(),
                  onConfirmStop: () => _confirmStopSession(scaffoldContext),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmStopSession(BuildContext context) async {
    final translations = Translations.of(context);
    final cubit = context.read<ClockCubit>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(translations.clock.stopSessionTitle),
        content: Text(translations.clock.stopSessionMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(translations.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(translations.clock.stop),
          ),
        ],
      ),
    );

    if (!context.mounted || confirmed != true) {
      return;
    }
    await cubit.stopSession();
  }
}

class _ClockBody extends StatelessWidget {
  const new({
    required this.controlsVisible,
    required this.onOpenPresetsDrawer,
    required this.onConfirmStop,
  });

  final bool controlsVisible;
  final VoidCallback onOpenPresetsDrawer;
  final VoidCallback onConfirmStop;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ClockCubit>();

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          BlocSelector<ClockCubit, ClockState, ClockBannerEvent?>(
            selector: (state) => state.activeBanner,
            builder: (context, banner) {
              if (banner == null) {
                return const SizedBox.shrink();
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: ExamReminderBanner(
                  banner: banner,
                  onDismiss: cubit.dismissBanner,
                ),
              );
            },
          ),
          Expanded(
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: cubit.toggleControlsVisibility,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: BlocSelector<ClockCubit, ClockState, DateTime>(
                    selector: (state) => state.displayTime,
                    builder: (context, time) => OsymAnalogClock(time: time),
                  ),
                ),
              ),
            ),
          ),
          if (controlsVisible)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.md),
              child: BlocBuilder<ClockCubit, ClockState>(
                buildWhen: (previous, current) =>
                    previous.selectedPreset != current.selectedPreset ||
                    previous.sessionStatus != current.sessionStatus,
                builder: (context, state) {
                  return SessionControlsBar(
                    selectedPreset: state.selectedPreset,
                    status: state.sessionStatus,
                    onOpenPresetsDrawer: onOpenPresetsDrawer,
                    onStart: () => unawaited(cubit.startSession()),
                    onPause: cubit.pauseSession,
                    onResume: cubit.resumeSession,
                    onStop: onConfirmStop,
                    onReset: cubit.resetCompletedSession,
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
