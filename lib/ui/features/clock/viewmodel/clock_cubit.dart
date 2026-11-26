import 'dart:async';

import 'package:exam_clock/domain/models/active_exam_session.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:exam_clock/domain/use_cases/history/record_exam_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/presets/get_exam_presets_use_case.dart';
import 'package:exam_clock/domain/use_cases/presets/get_selected_preset_id_use_case.dart';
import 'package:exam_clock/domain/use_cases/presets/save_selected_preset_id_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/clear_active_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/get_active_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/save_active_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/start_exam_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/stop_exam_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/trigger_exam_alert_use_case.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:injectable/injectable.dart';

/// State controller for the ÖSYM-style analog clock and exam sessions.
///
/// Active sessions (running or paused) are persisted to local storage so they
/// resume seamlessly after the app is closed and reopened.
@injectable
class ClockCubit extends Cubit<ClockState> with LoggerMixin<ClockCubit> {
  new(
    this._getExamPresetsUseCase,
    this._getSelectedPresetIdUseCase,
    this._saveSelectedPresetIdUseCase,
    this._getActiveSessionUseCase,
    this._saveActiveSessionUseCase,
    this._clearActiveSessionUseCase,
    this._startExamSessionUseCase,
    this._stopExamSessionUseCase,
    this._triggerExamAlertUseCase,
    this._recordExamSessionUseCase,
  ) : _now = DateTime.now,
      super(ClockState(displayTime: DateTime.now()));

  /// Test-only constructor allowing a deterministic clock source.
  @visibleForTesting
  new withClock(
    this._getExamPresetsUseCase,
    this._getSelectedPresetIdUseCase,
    this._saveSelectedPresetIdUseCase,
    this._getActiveSessionUseCase,
    this._saveActiveSessionUseCase,
    this._clearActiveSessionUseCase,
    this._startExamSessionUseCase,
    this._stopExamSessionUseCase,
    this._triggerExamAlertUseCase,
    this._recordExamSessionUseCase, {
    required DateTime Function() clockNow,
  }) : _now = clockNow,
       super(ClockState(displayTime: clockNow()));

  final GetExamPresetsUseCase _getExamPresetsUseCase;
  final GetSelectedPresetIdUseCase _getSelectedPresetIdUseCase;
  final SaveSelectedPresetIdUseCase _saveSelectedPresetIdUseCase;
  final GetActiveSessionUseCase _getActiveSessionUseCase;
  final SaveActiveSessionUseCase _saveActiveSessionUseCase;
  final ClearActiveSessionUseCase _clearActiveSessionUseCase;
  final StartExamSessionUseCase _startExamSessionUseCase;
  final StopExamSessionUseCase _stopExamSessionUseCase;
  final TriggerExamAlertUseCase _triggerExamAlertUseCase;
  final RecordExamSessionUseCase _recordExamSessionUseCase;
  final DateTime Function() _now;

  Timer? _ticker;
  Timer? _bannerTimer;
  DateTime? _sessionWallStart;
  DateTime? _runSegmentStart;
  int _accumulatedSeconds = 0;

  /// Whether an exam session is currently running or paused.
  bool get hasActiveSession =>
      state.sessionStatus == ExamClockSessionStatus.running ||
      state.sessionStatus == ExamClockSessionStatus.paused;

  /// Starts the 1-second clock ticker and restores either a persisted active
  /// session or the last selected preset (falling back to the first preset).
  Future<void> initialize() async {
    log.info('Initializing ClockCubit');
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => tick());

    final presetsResult = await _getExamPresetsUseCase();
    final savedIdResult = await _getSelectedPresetIdUseCase();
    final activeSessionResult = await _getActiveSessionUseCase();

    final presets = presetsResult.getOrElse((_) => const []);
    final savedId = savedIdResult.getOrElse((_) => null);
    final persistedSession = activeSessionResult.getOrElse((_) => null);

    if (persistedSession != null) {
      final sessionPreset = presets
          .where((p) => p.id == persistedSession.presetId)
          .firstOrNull;
      if (sessionPreset != null) {
        await _restoreActiveSession(sessionPreset, persistedSession);
        return;
      }
      log.warning(
        'Persisted active session references missing preset '
        '${persistedSession.presetId}; clearing it',
      );
      await _clearActiveSessionUseCase();
    }

    if (presets.isNotEmpty) {
      final matched = presets.where((p) => p.id == savedId).firstOrNull;
      final initialPreset = matched ?? presets.first;
      await selectPreset(initialPreset);
    } else {
      tick();
    }
  }

  Future<void> _restoreActiveSession(
    ExamPreset preset,
    ActiveExamSession session,
  ) async {
    final now = _now();
    final totalDurationSeconds = preset.duration.inSeconds;

    _sessionWallStart = session.sessionStartedAt;
    _accumulatedSeconds = session.accumulatedSeconds;

    if (session.isPaused) {
      _runSegmentStart = null;
      final clamped = _accumulatedSeconds.clamp(0, totalDurationSeconds);
      log.info('Restored paused session for "${preset.name}" at ${clamped}s');
      emit(
        state.copyWith(
          selectedPreset: preset,
          sessionStatus: ExamClockSessionStatus.paused,
          displayTime: preset.startTime
              .toDateTime(now)
              .add(Duration(seconds: clamped)),
          elapsedSeconds: clamped,
          triggeredReminderIds: session.triggeredReminderIds.toSet(),
          activeBanner: null,
          failure: null,
        ),
      );
      await _saveSelectedPresetIdUseCase(preset.id);
      return;
    }

    _runSegmentStart = session.runningSince ?? now;
    final elapsed = _computeCurrentElapsedSeconds();

    if (elapsed >= totalDurationSeconds) {
      log.info(
        'Persisted session for "${preset.name}" finished while app was closed',
      );
      final simulatedEnd = preset.startTime
          .toDateTime(now)
          .add(preset.duration);
      emit(state.copyWith(selectedPreset: preset));
      await _saveSelectedPresetIdUseCase(preset.id);
      await _handleSessionCompleted(preset, simulatedEnd, now);
      return;
    }

    final remainingSeconds = totalDurationSeconds - elapsed;
    final restoredTriggered = Set<String>.from(session.triggeredReminderIds);
    for (final reminder in preset.reminders) {
      if (remainingSeconds <= reminder.minutesBeforeEnd * 60) {
        restoredTriggered.add(reminder.id);
      }
    }

    log.info(
      'Restored running session for "${preset.name}" at ${elapsed}s elapsed',
    );
    emit(
      state.copyWith(
        selectedPreset: preset,
        sessionStatus: ExamClockSessionStatus.running,
        displayTime: preset.startTime
            .toDateTime(now)
            .add(Duration(seconds: elapsed)),
        elapsedSeconds: elapsed,
        triggeredReminderIds: restoredTriggered,
        activeBanner: null,
        failure: null,
      ),
    );

    await _saveSelectedPresetIdUseCase(preset.id);
    await _persistActiveSession(
      preset: preset,
      isPaused: false,
      triggeredReminderIds: restoredTriggered,
    );
    await _startExamSessionUseCase();
  }

  /// Selects an [ExamPreset], stops any active session, previews its start
  /// time, and persists it as the latest selected preset.
  Future<void> selectPreset(ExamPreset preset) async {
    if (hasActiveSession) {
      await stopSession();
    }

    log.info('Selected exam preset: ${preset.name} (${preset.id})');
    final anchor = _now();
    emit(
      state.copyWith(
        selectedPreset: preset,
        sessionStatus: ExamClockSessionStatus.idle,
        displayTime: preset.startTime.toDateTime(anchor),
        elapsedSeconds: 0,
        triggeredReminderIds: const {},
        activeBanner: null,
        failure: null,
      ),
    );

    final saveResult = await _saveSelectedPresetIdUseCase(preset.id);
    saveResult.fold(
      (failure) =>
          log.warning('Failed to persist selected preset: ${failure.message}'),
      (_) {},
    );
  }

  /// Keeps the selected preset synchronized after presets are created, edited,
  /// or soft-deleted from the drawer.
  Future<void> syncWithAvailablePresets(List<ExamPreset> presets) async {
    if (presets.isEmpty) {
      return;
    }

    final current = state.selectedPreset;
    if (current == null) {
      await selectPreset(presets.first);
      return;
    }

    final updated = presets.where((p) => p.id == current.id).firstOrNull;
    if (updated == null) {
      log.info(
        'Selected preset "${current.name}" was removed; '
        'falling back to "${presets.first.name}"',
      );
      await selectPreset(presets.first);
      return;
    }

    if (updated != current) {
      log.info('Refreshing edited selected preset "${updated.name}"');
      emit(
        state.copyWith(
          selectedPreset: updated,
          displayTime: state.sessionStatus == ExamClockSessionStatus.idle
              ? updated.startTime.toDateTime(_now())
              : state.displayTime,
        ),
      );
    }
  }

  /// Starts a new simulated exam session at the selected preset's start time
  /// and persists it to local storage.
  Future<void> startSession() async {
    final preset = state.selectedPreset;
    if (preset == null) {
      return;
    }

    log.info('Starting simulated exam session for "${preset.name}"');
    final now = _now();
    _sessionWallStart = now;
    _runSegmentStart = now;
    _accumulatedSeconds = 0;

    emit(
      state.copyWith(
        sessionStatus: ExamClockSessionStatus.running,
        displayTime: preset.startTime.toDateTime(now),
        elapsedSeconds: 0,
        triggeredReminderIds: const {},
        activeBanner: null,
        failure: null,
      ),
    );

    await _persistActiveSession(
      preset: preset,
      isPaused: false,
      triggeredReminderIds: const {},
    );

    final result = await _startExamSessionUseCase();
    result.fold((failure) {
      log.warning('Device control start warning: ${failure.message}');
      emit(state.copyWith(failure: failure));
    }, (_) {});
  }

  /// Pauses the active simulated exam session and updates persistent storage.
  void pauseSession() {
    final preset = state.selectedPreset;
    if (preset == null ||
        state.sessionStatus != ExamClockSessionStatus.running) {
      return;
    }
    _accumulatedSeconds = _computeCurrentElapsedSeconds();
    _runSegmentStart = null;
    log.info('Paused exam session at ${_accumulatedSeconds}s');
    emit(
      state.copyWith(
        sessionStatus: ExamClockSessionStatus.paused,
        elapsedSeconds: _accumulatedSeconds,
      ),
    );

    unawaited(
      _persistActiveSession(
        preset: preset,
        isPaused: true,
        triggeredReminderIds: state.triggeredReminderIds,
      ),
    );
  }

  /// Resumes a paused simulated exam session and updates persistent storage.
  void resumeSession() {
    final preset = state.selectedPreset;
    if (preset == null ||
        state.sessionStatus != ExamClockSessionStatus.paused) {
      return;
    }
    _runSegmentStart = _now();
    log.info('Resumed exam session from ${_accumulatedSeconds}s');
    emit(state.copyWith(sessionStatus: ExamClockSessionStatus.running));

    unawaited(
      _persistActiveSession(
        preset: preset,
        isPaused: false,
        triggeredReminderIds: state.triggeredReminderIds,
      ),
    );
  }

  /// Stops an active or paused session early, clears persistent active state,
  /// records it to history (if any time elapsed), and restores device controls.
  Future<void> stopSession() async {
    final preset = state.selectedPreset;
    final status = state.sessionStatus;
    if (preset == null ||
        (status != ExamClockSessionStatus.running &&
            status != ExamClockSessionStatus.paused)) {
      return;
    }

    final elapsed = status == ExamClockSessionStatus.running
        ? _computeCurrentElapsedSeconds()
        : _accumulatedSeconds;
    final endedAt = _now();
    final startedAt = _sessionWallStart ?? endedAt;

    _runSegmentStart = null;
    _sessionWallStart = null;
    _accumulatedSeconds = 0;

    log.info('Stopping exam session early at ${elapsed}s');
    emit(
      state.copyWith(
        sessionStatus: ExamClockSessionStatus.idle,
        displayTime: preset.startTime.toDateTime(endedAt),
        elapsedSeconds: 0,
        triggeredReminderIds: const {},
        activeBanner: null,
      ),
    );

    await _clearActiveSessionUseCase();
    await _stopExamSessionUseCase();

    if (elapsed > 0) {
      final record = ExamSessionRecord(
        presetId: preset.id,
        presetName: preset.name,
        plannedStartTime: preset.startTime,
        plannedEndTime: preset.endTime,
        startedAt: startedAt,
        endedAt: endedAt,
        actualElapsed: Duration(seconds: elapsed),
        status: ExamSessionStatus.stoppedEarly,
      );
      final saveResult = await _recordExamSessionUseCase(record);
      saveResult.fold(
        (failure) =>
            log.warning('Failed to record stopped session: ${failure.message}'),
        (_) {},
      );
    }
  }

  /// Resets a completed session back to ready state for the selected preset.
  void resetCompletedSession() {
    final preset = state.selectedPreset;
    if (preset == null) {
      return;
    }
    log.info('Resetting completed session for "${preset.name}"');
    emit(
      state.copyWith(
        sessionStatus: ExamClockSessionStatus.idle,
        displayTime: preset.startTime.toDateTime(_now()),
        elapsedSeconds: 0,
        triggeredReminderIds: const {},
        activeBanner: null,
      ),
    );
  }

  /// Toggles visibility of the app bar and bottom session controls.
  void toggleControlsVisibility() {
    emit(state.copyWith(controlsVisible: !state.controlsVisible));
  }

  /// Dismisses the currently visible reminder/completion banner.
  void dismissBanner() {
    _bannerTimer?.cancel();
    emit(state.copyWith(activeBanner: null));
  }

  /// Advances the clock state by one tick (exposed for deterministic tests).
  void tick() {
    final now = _now();

    if (state.sessionStatus == ExamClockSessionStatus.idle) {
      if (state.selectedPreset == null) {
        emit(state.copyWith(displayTime: now));
      }
      return;
    }

    if (state.sessionStatus != ExamClockSessionStatus.running) {
      return;
    }

    final preset = state.selectedPreset;
    if (preset == null) {
      return;
    }

    final totalDurationSeconds = preset.duration.inSeconds;
    final elapsed = _computeCurrentElapsedSeconds();
    final clampedElapsed = elapsed.clamp(0, totalDurationSeconds);
    final simulatedTime = preset.startTime
        .toDateTime(now)
        .add(Duration(seconds: clampedElapsed));

    final remainingSeconds = totalDurationSeconds - clampedElapsed;

    if (remainingSeconds <= 0) {
      unawaited(_handleSessionCompleted(preset, simulatedTime, now));
      return;
    }

    final updatedTriggered = Set<String>.from(state.triggeredReminderIds);
    ClockBannerEvent? triggeredBanner;

    for (final reminder in preset.reminders) {
      if (updatedTriggered.contains(reminder.id)) {
        continue;
      }
      if (remainingSeconds <= reminder.minutesBeforeEnd * 60) {
        updatedTriggered.add(reminder.id);
        triggeredBanner = ClockBannerEvent.reminder(
          minutesRemaining: reminder.minutesBeforeEnd,
          customLabel: reminder.customLabel,
        );
        log.info(
          'Reminder triggered for "${preset.name}": '
          '${reminder.minutesBeforeEnd}m remaining',
        );
      }
    }

    emit(
      state.copyWith(
        displayTime: simulatedTime,
        elapsedSeconds: clampedElapsed,
        triggeredReminderIds: updatedTriggered,
        activeBanner: triggeredBanner ?? state.activeBanner,
      ),
    );

    if (triggeredBanner != null) {
      _scheduleBannerAutoHide();
      unawaited(
        _persistActiveSession(
          preset: preset,
          isPaused: false,
          triggeredReminderIds: updatedTriggered,
        ),
      );
      unawaited(_triggerExamAlertUseCase());
    }
  }

  Future<void> _handleSessionCompleted(
    ExamPreset preset,
    DateTime simulatedEndTime,
    DateTime wallEndTime,
  ) async {
    final startedAt = _sessionWallStart ?? wallEndTime;
    final totalSeconds = preset.duration.inSeconds;

    _runSegmentStart = null;
    _sessionWallStart = null;
    _accumulatedSeconds = 0;

    log.info('Exam session completed for "${preset.name}"');
    emit(
      state.copyWith(
        displayTime: simulatedEndTime,
        sessionStatus: ExamClockSessionStatus.completed,
        elapsedSeconds: totalSeconds,
        activeBanner: const ClockBannerEvent.completed(),
      ),
    );

    await _clearActiveSessionUseCase();
    await _triggerExamAlertUseCase();
    await _stopExamSessionUseCase();

    final record = ExamSessionRecord(
      presetId: preset.id,
      presetName: preset.name,
      plannedStartTime: preset.startTime,
      plannedEndTime: preset.endTime,
      startedAt: startedAt,
      endedAt: wallEndTime,
      actualElapsed: preset.duration,
      status: ExamSessionStatus.completed,
    );
    final saveResult = await _recordExamSessionUseCase(record);
    saveResult.fold(
      (failure) =>
          log.warning('Failed to record completed session: ${failure.message}'),
      (_) {},
    );
  }

  Future<void> _persistActiveSession({
    required ExamPreset preset,
    required bool isPaused,
    required Set<String> triggeredReminderIds,
  }) async {
    final session = ActiveExamSession(
      presetId: preset.id,
      isPaused: isPaused,
      sessionStartedAt: _sessionWallStart ?? _now(),
      runningSince: isPaused ? null : _runSegmentStart,
      accumulatedSeconds: _accumulatedSeconds,
      triggeredReminderIds: triggeredReminderIds.toList(),
    );
    final result = await _saveActiveSessionUseCase(session);
    result.fold(
      (failure) =>
          log.warning('Failed to persist active session: ${failure.message}'),
      (_) {},
    );
  }

  int _computeCurrentElapsedSeconds() {
    final segmentStart = _runSegmentStart;
    if (segmentStart == null) {
      return _accumulatedSeconds;
    }
    final diff = _now().difference(segmentStart).inSeconds;
    return _accumulatedSeconds + (diff > 0 ? diff : 0);
  }

  void _scheduleBannerAutoHide() {
    _bannerTimer?.cancel();
    _bannerTimer = Timer(const Duration(seconds: 8), () {
      if (!isClosed && state.activeBanner is ClockReminderBanner) {
        emit(state.copyWith(activeBanner: null));
      }
    });
  }

  @override
  Future<void> close() async {
    _ticker?.cancel();
    _bannerTimer?.cancel();
    return await super.close();
  }
}
