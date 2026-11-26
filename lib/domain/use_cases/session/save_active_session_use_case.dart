import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/active_exam_session.dart';
import 'package:exam_clock/domain/repositories/active_session_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Persists the current active exam session snapshot to local storage.
@injectable
class SaveActiveSessionUseCase with LoggerMixin<SaveActiveSessionUseCase> {
  new(this._repository);

  final ActiveSessionRepository _repository;

  Future<Either<Failure, Unit>> call(ActiveExamSession session) {
    log.fine(
      'Persisting active session for preset ${session.presetId} '
      '(paused: ${session.isPaused}, '
      'accumulated: ${session.accumulatedSeconds}s)',
    );
    return _repository.saveActiveSession(session);
  }
}
