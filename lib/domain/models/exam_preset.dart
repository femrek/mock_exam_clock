import 'package:exam_clock/domain/models/exam_reminder.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_preset.freezed.dart';

/// Represents an exam timing preset (official or user-created).
@freezed
abstract class ExamPreset with _$ExamPreset {
  const factory({
    required String id,
    required String name,
    required ExamTime startTime,
    required ExamTime endTime,
    required List<ExamReminder> reminders,
    @Default(false) bool isOfficial,
  }) = _ExamPreset;

  const new _();

  /// Total duration between [startTime] and [endTime].
  Duration get duration =>
      Duration(minutes: endTime.totalMinutes - startTime.totalMinutes);
}
