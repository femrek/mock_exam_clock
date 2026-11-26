import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:exam_clock/domain/repositories/session_history_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Retrieves recorded exam practice sessions ordered newest first.
@injectable
class GetSessionHistoryUseCase with LoggerMixin<GetSessionHistoryUseCase> {
  new(this._repository);

  final SessionHistoryRepository _repository;

  Future<Either<Failure, List<ExamSessionRecord>>> call() {
    log.fine('Loading exam session history');
    return _repository.getHistory();
  }
}
