import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_state.freezed.dart';

/// Immutable UI state for the Session History screen.
@freezed
sealed class HistoryState with _$HistoryState {
  const factory loading() = HistoryLoading;

  const factory loaded({
    required List<ExamSessionRecord> records,
    Failure? actionFailure,
  }) = HistoryLoaded;

  const factory failure(Failure failure) = HistoryFailure;
}
