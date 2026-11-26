import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_time.freezed.dart';

/// Pure-Dart representation of a 24-hour clock time (hour + minute).
@freezed
abstract class ExamTime with _$ExamTime {
  const factory({required int hour, required int minute}) = _ExamTime;

  const new _();

  /// Total minutes elapsed since midnight (`00:00`).
  int get totalMinutes => hour * 60 + minute;

  /// Converts this exam time to a [DateTime] anchored on [referenceDate].
  DateTime toDateTime(DateTime referenceDate) => DateTime(
    referenceDate.year,
    referenceDate.month,
    referenceDate.day,
    hour,
    minute,
  );
}
