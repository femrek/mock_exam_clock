import 'package:exam_clock/data/models/exam_session_entity.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:exam_clock/domain/models/exam_time.dart';

/// Maps between [ExamSessionEntity] (ObjectBox) and [ExamSessionRecord].
abstract final class ExamSessionMapper {
  /// Converts a persisted [entity] into a pure-Dart [ExamSessionRecord].
  static ExamSessionRecord toDomain(ExamSessionEntity entity) {
    final status = ExamSessionStatus.values.firstWhere(
      (value) => value.name == entity.status,
      orElse: () => ExamSessionStatus.stoppedEarly,
    );

    return ExamSessionRecord(
      id: entity.id,
      presetId: entity.presetId,
      presetName: entity.presetName,
      plannedStartTime: ExamTime(
        hour: entity.plannedStartHour,
        minute: entity.plannedStartMinute,
      ),
      plannedEndTime: ExamTime(
        hour: entity.plannedEndHour,
        minute: entity.plannedEndMinute,
      ),
      startedAt: entity.startedAt,
      endedAt: entity.endedAt,
      actualElapsed: Duration(seconds: entity.actualElapsedSeconds),
      status: status,
    );
  }

  /// Converts a domain [record] into an [ExamSessionEntity].
  static ExamSessionEntity toEntity(ExamSessionRecord record) {
    return ExamSessionEntity(
      id: record.id,
      presetId: record.presetId,
      presetName: record.presetName,
      plannedStartHour: record.plannedStartTime.hour,
      plannedStartMinute: record.plannedStartTime.minute,
      plannedEndHour: record.plannedEndTime.hour,
      plannedEndMinute: record.plannedEndTime.minute,
      startedAt: record.startedAt,
      endedAt: record.endedAt,
      actualElapsedSeconds: record.actualElapsed.inSeconds,
      status: record.status.name,
    );
  }
}
