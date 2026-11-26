import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/session_history_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Permanently deletes a single exam session record from history.
@injectable
class DeleteSessionHistoryUseCase
    with LoggerMixin<DeleteSessionHistoryUseCase> {
  new(this._repository);

  final SessionHistoryRepository _repository;

  Future<Either<Failure, Unit>> call(int sessionId) {
    log.info('Permanently deleting session history record: $sessionId');
    return _repository.deleteSession(sessionId);
  }
}
