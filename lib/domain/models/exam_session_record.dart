import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_session_record.freezed.dart';

/// Outcome of a recorded exam practice session.
enum ExamSessionStatus {
  /// Session ran all the way to the preset end time.
  completed,

  /// Session was stopped before reaching the preset end time.
  stoppedEarly,
}

/// Immutable history record of a single exam practice session.
@freezed
abstract class ExamSessionRecord with _$ExamSessionRecord {
  const factory({
    required String presetId,
    required String presetName,
    required ExamTime plannedStartTime,
    required ExamTime plannedEndTime,
    required DateTime startedAt,
    required DateTime endedAt,
    required Duration actualElapsed,
    required ExamSessionStatus status,
    @Default(0) int id,
  }) = _ExamSessionRecord;

  const new _();

  /// Planned duration of the exam preset at the time of the session.
  Duration get plannedDuration => Duration(
    minutes: plannedEndTime.totalMinutes - plannedStartTime.totalMinutes,
  );
}
