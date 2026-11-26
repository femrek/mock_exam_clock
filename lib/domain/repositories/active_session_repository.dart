import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/active_exam_session.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for persisting an active exam session across app restarts.
abstract interface class ActiveSessionRepository {
  /// Returns the persisted active session, or `null` if no session is active.
  Future<Either<Failure, ActiveExamSession?>> getActiveSession();

  /// Persists the current [session] snapshot to local storage.
  Future<Either<Failure, Unit>> saveActiveSession(ActiveExamSession session);

  /// Clears any persisted active session snapshot.
  Future<Either<Failure, Unit>> clearActiveSession();
}
