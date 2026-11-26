import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/data/datasources/objectbox.g.dart';
import 'package:exam_clock/data/datasources/objectbox_store.dart';
import 'package:exam_clock/data/mappers/exam_session_mapper.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:exam_clock/domain/repositories/session_history_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart' hide Order;
import 'package:injectable/injectable.dart' hide Order;

/// ObjectBox-backed implementation of [SessionHistoryRepository].
///
/// Deletions are permanent (hard delete) via `Box.remove` and `Box.removeAll`.
@LazySingleton(as: SessionHistoryRepository)
class SessionHistoryRepositoryImpl
    with LoggerMixin<SessionHistoryRepositoryImpl>
    implements SessionHistoryRepository {
  new(this._store);

  final ObjectBoxStore _store;

  @override
  Future<Either<Failure, List<ExamSessionRecord>>> getHistory() async {
    try {
      final query = _store.sessionBox
          .query()
          .order(ExamSessionEntity_.startedAt, flags: Order.descending)
          .build();
      try {
        final records = query.find().map(ExamSessionMapper.toDomain).toList();
        log.fine('Loaded ${records.length} exam session history records');
        return Right(records);
      } finally {
        query.close();
      }
    } on Exception catch (e, s) {
      log.severe('Failed to load session history from ObjectBox', e, s);
      return Left(StorageFailure('Failed to load session history: $e'));
    }
  }

  @override
  Future<Either<Failure, ExamSessionRecord>> recordSession(
    ExamSessionRecord record,
  ) async {
    try {
      final entity = ExamSessionMapper.toEntity(record);
      final assignedId = _store.sessionBox.put(entity);
      log.info(
        'Recorded session #$assignedId for "${record.presetName}" '
        '(${record.status.name})',
      );
      return Right(record.copyWith(id: assignedId));
    } on Exception catch (e, s) {
      log.severe('Failed to record exam session', e, s);
      return Left(StorageFailure('Failed to save session history: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteSession(int id) async {
    try {
      final removed = _store.sessionBox.remove(id);
      log.info('Permanently deleted session #$id (removed: $removed)');
      return const Right(unit);
    } on Exception catch (e, s) {
      log.severe('Failed to delete session #$id', e, s);
      return Left(StorageFailure('Failed to delete session record: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> clearHistory() async {
    try {
      final count = _store.sessionBox.removeAll();
      log.info('Permanently cleared $count session history records');
      return const Right(unit);
    } on Exception catch (e, s) {
      log.severe('Failed to clear session history', e, s);
      return Left(StorageFailure('Failed to clear session history: $e'));
    }
  }
}
