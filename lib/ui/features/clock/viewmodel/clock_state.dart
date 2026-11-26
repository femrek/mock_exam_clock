import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'clock_state.freezed.dart';

/// Lifecycle state of an exam clock session.
enum ExamClockSessionStatus {
  /// No exam session active; clock displays live wall-clock time.
  idle,

  /// Simulated exam session is actively ticking forward from preset startTime.
  running,

  /// Simulated exam session is paused.
  paused,

  /// Simulated exam session reached preset endTime.
  completed,
}

/// Active notification banner displayed on the clock screen.
@freezed
sealed class ClockBannerEvent with _$ClockBannerEvent {
  const factory reminder({required int minutesRemaining, String? customLabel}) =
      ClockReminderBanner;

  const factory completed() = ClockCompletedBanner;
}

/// Immutable UI state for the Clock feature.
@freezed
abstract class ClockState with _$ClockState {
  const factory({
    required DateTime displayTime,
    ExamPreset? selectedPreset,
    @Default(ExamClockSessionStatus.idle) ExamClockSessionStatus sessionStatus,
    @Default(0) int elapsedSeconds,
    @Default(<String>{}) Set<String> triggeredReminderIds,
    ClockBannerEvent? activeBanner,
    @Default(true) bool controlsVisible,
    Failure? failure,
  }) = _ClockState;
}
