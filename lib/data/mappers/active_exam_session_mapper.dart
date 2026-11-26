import 'package:exam_clock/data/models/active_exam_session_entity.dart';
import 'package:exam_clock/domain/models/active_exam_session.dart';

/// Maps between [ActiveExamSessionEntity] and [ActiveExamSession].
abstract final class ActiveExamSessionMapper {
  /// Converts a persisted [entity] into a pure-Dart [ActiveExamSession].
  static ActiveExamSession toDomain(ActiveExamSessionEntity entity) {
    return ActiveExamSession(
      presetId: entity.presetId,
      isPaused: entity.isPaused,
      sessionStartedAt: DateTime.fromMillisecondsSinceEpoch(
        entity.sessionStartedAtMs,
      ),
      runningSince: entity.runningSinceMs != null
          ? DateTime.fromMillisecondsSinceEpoch(entity.runningSinceMs!)
          : null,
      accumulatedSeconds: entity.accumulatedSeconds,
      triggeredReminderIds: entity.triggeredReminderIds,
    );
  }

  /// Converts a domain [session] into a serializable [ActiveExamSessionEntity].
  static ActiveExamSessionEntity toEntity(ActiveExamSession session) {
    return ActiveExamSessionEntity(
      presetId: session.presetId,
      isPaused: session.isPaused,
      sessionStartedAtMs: session.sessionStartedAt.millisecondsSinceEpoch,
      runningSinceMs: session.runningSince?.millisecondsSinceEpoch,
      accumulatedSeconds: session.accumulatedSeconds,
      triggeredReminderIds: session.triggeredReminderIds,
    );
  }
}
