import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/active_exam_session.dart';
import 'package:exam_clock/domain/repositories/active_session_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Loads a persisted active exam session if one was running or paused before
/// the app closed.
@injectable
class GetActiveSessionUseCase with LoggerMixin<GetActiveSessionUseCase> {
  new(this._repository);

  final ActiveSessionRepository _repository;

  Future<Either<Failure, ActiveExamSession?>> call() {
    log.fine('Checking for persisted active exam session');
    return _repository.getActiveSession();
  }
}
