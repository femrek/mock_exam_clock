import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/active_session_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Removes any persisted active exam session snapshot from local storage.
@injectable
class ClearActiveSessionUseCase with LoggerMixin<ClearActiveSessionUseCase> {
  new(this._repository);

  final ActiveSessionRepository _repository;

  Future<Either<Failure, Unit>> call() {
    log.fine('Clearing persisted active exam session');
    return _repository.clearActiveSession();
  }
}
