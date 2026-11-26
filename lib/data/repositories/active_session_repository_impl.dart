import 'dart:convert';

import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/data/mappers/active_exam_session_mapper.dart';
import 'package:exam_clock/data/models/active_exam_session_entity.dart';
import 'package:exam_clock/domain/models/active_exam_session.dart';
import 'package:exam_clock/domain/repositories/active_session_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// `SharedPreferences`-backed implementation of [ActiveSessionRepository].
@LazySingleton(as: ActiveSessionRepository)
class ActiveSessionRepositoryImpl
    with LoggerMixin<ActiveSessionRepositoryImpl>
    implements ActiveSessionRepository {
  new(this._preferences);

  static const String _storageKey = 'active_exam_session_v1';

  final SharedPreferences _preferences;

  @override
  Future<Either<Failure, ActiveExamSession?>> getActiveSession() async {
    try {
      final raw = _preferences.getString(_storageKey);
      if (raw == null || raw.isEmpty) {
        return const Right(null);
      }
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final entity = ActiveExamSessionEntity.fromJson(decoded);
      return Right(ActiveExamSessionMapper.toDomain(entity));
    } on Exception catch (e, s) {
      log.severe('Failed to load active exam session', e, s);
      return Left(StorageFailure('Failed to load active exam session: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveActiveSession(
    ActiveExamSession session,
  ) async {
    try {
      final entity = ActiveExamSessionMapper.toEntity(session);
      await _preferences.setString(_storageKey, jsonEncode(entity.toJson()));
      log.fine('Saved active exam session for preset ${session.presetId}');
      return const Right(unit);
    } on Exception catch (e, s) {
      log.severe('Failed to save active exam session', e, s);
      return Left(StorageFailure('Failed to save active exam session: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> clearActiveSession() async {
    try {
      await _preferences.remove(_storageKey);
      log.fine('Cleared active exam session from storage');
      return const Right(unit);
    } on Exception catch (e, s) {
      log.severe('Failed to clear active exam session', e, s);
      return Left(StorageFailure('Failed to clear active exam session: $e'));
    }
  }
}
