import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/session_history_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Permanently clears all exam session history records.
@injectable
class ClearSessionHistoryUseCase with LoggerMixin<ClearSessionHistoryUseCase> {
  new(this._repository);

  final SessionHistoryRepository _repository;

  Future<Either<Failure, Unit>> call() {
    log.info('Permanently clearing all exam session history');
    return _repository.clearHistory();
  }
}
