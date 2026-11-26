import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:exam_clock/domain/repositories/session_history_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Persists a completed or stopped-early exam session record.
@injectable
class RecordExamSessionUseCase with LoggerMixin<RecordExamSessionUseCase> {
  new(this._repository);

  final SessionHistoryRepository _repository;

  Future<Either<Failure, ExamSessionRecord>> call(ExamSessionRecord record) {
    log.info(
      'Recording exam session for "${record.presetName}" '
      '(${record.status.name}, elapsed: ${record.actualElapsed.inSeconds}s)',
    );
    return _repository.recordSession(record);
  }
}
