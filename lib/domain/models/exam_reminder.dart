import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_reminder.freezed.dart';

/// A scheduled reminder triggered [minutesBeforeEnd] before an exam finishes.
@freezed
abstract class ExamReminder with _$ExamReminder {
  const factory({
    required String id,
    required int minutesBeforeEnd,
    String? customLabel,
  }) = _ExamReminder;
}
