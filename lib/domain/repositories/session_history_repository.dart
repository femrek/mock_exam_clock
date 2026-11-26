import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for persisting and permanently deleting exam session history.
abstract interface class SessionHistoryRepository {
  /// Returns all recorded sessions ordered newest first.
  Future<Either<Failure, List<ExamSessionRecord>>> getHistory();

  /// Persists a completed or stopped-early [record] and returns it with its ID.
  Future<Either<Failure, ExamSessionRecord>> recordSession(
    ExamSessionRecord record,
  );

  /// Permanently removes the session record with [id].
  Future<Either<Failure, Unit>> deleteSession(int id);

  /// Permanently removes all recorded session history entries.
  Future<Either<Failure, Unit>> clearHistory();
}
