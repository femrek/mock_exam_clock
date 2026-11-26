import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_exam_session.freezed.dart';

/// Persisted snapshot of an in-progress (running or paused) exam session so
/// it survives app restarts and process termination.
@freezed
abstract class ActiveExamSession with _$ActiveExamSession {
  const factory({
    required String presetId,
    required bool isPaused,
    required DateTime sessionStartedAt,
    required int accumulatedSeconds,
    required List<String> triggeredReminderIds,
    DateTime? runningSince,
  }) = _ActiveExamSession;
}
