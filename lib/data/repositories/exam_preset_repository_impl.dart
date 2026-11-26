import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/data/datasources/objectbox.g.dart';
import 'package:exam_clock/data/datasources/objectbox_store.dart';
import 'package:exam_clock/data/datasources/official_exam_presets.dart';
import 'package:exam_clock/data/mappers/exam_preset_mapper.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ObjectBox-backed implementation of [ExamPresetRepository] with
/// `SharedPreferences` persistence for the last selected preset ID.
///
/// Combines immutable [officialExamPresets] with user-created custom presets
/// stored in ObjectBox using soft deletion (`isDeleted = true`).
@LazySingleton(as: ExamPresetRepository)
class ExamPresetRepositoryImpl
    with LoggerMixin<ExamPresetRepositoryImpl>
    implements ExamPresetRepository {
  new(this._store, this._preferences);

  static const String _selectedPresetKey = 'selected_exam_preset_id_v1';

  final ObjectBoxStore _store;
  final SharedPreferences _preferences;

  @override
  Future<Either<Failure, List<ExamPreset>>> getPresets() async {
    try {
      final query = _store.presetBox
          .query(ExamPresetEntity_.isDeleted.equals(false))
          .order(ExamPresetEntity_.createdAt)
          .build();
      try {
        final entities = query.find();
        final customPresets = entities.map(ExamPresetMapper.toDomain).toList();
        log.fine(
          'Loaded ${officialExamPresets.length} official and '
          '${customPresets.length} custom presets',
        );
        return Right([...officialExamPresets, ...customPresets]);
      } finally {
        query.close();
      }
    } on Exception catch (e, s) {
      log.severe('Failed to load exam presets from ObjectBox', e, s);
      return Left(StorageFailure('Failed to load exam presets: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> savePreset(ExamPreset preset) async {
    try {
      final query = _store.presetBox
          .query(ExamPresetEntity_.presetId.equals(preset.id))
          .build();
      try {
        final existing = query.findFirst();
        final entity = ExamPresetMapper.toEntity(preset, existing: existing);
        _store.presetBox.put(entity);
        log.info('Saved custom preset "${preset.name}" (${preset.id})');
        return const Right(unit);
      } finally {
        query.close();
      }
    } on Exception catch (e, s) {
      log.severe('Failed to save exam preset ${preset.id}', e, s);
      return Left(StorageFailure('Failed to save exam preset: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> deletePreset(String id) async {
    try {
      final query = _store.presetBox
          .query(ExamPresetEntity_.presetId.equals(id))
          .build();
      try {
        final existing = query.findFirst();
        if (existing == null) {
          log.warning('Preset not found for soft delete: $id');
          return const Right(unit);
        }
        final now = DateTime.now();
        existing
          ..isDeleted = true
          ..deletedAt = now
          ..updatedAt = now;
        _store.presetBox.put(existing);
        log.info('Soft-deleted custom preset: $id');
        return const Right(unit);
      } finally {
        query.close();
      }
    } on Exception catch (e, s) {
      log.severe('Failed to soft-delete exam preset $id', e, s);
      return Left(StorageFailure('Failed to delete exam preset: $e'));
    }
  }

  @override
  Future<Either<Failure, String?>> getSelectedPresetId() async {
    try {
      return Right(_preferences.getString(_selectedPresetKey));
    } on Exception catch (e, s) {
      log.severe('Failed to read selected preset ID', e, s);
      return Left(StorageFailure('Failed to read selected preset: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveSelectedPresetId(String presetId) async {
    try {
      await _preferences.setString(_selectedPresetKey, presetId);
      log.fine('Saved selected preset ID: $presetId');
      return const Right(unit);
    } on Exception catch (e, s) {
      log.severe('Failed to save selected preset ID', e, s);
      return Left(StorageFailure('Failed to save selected preset: $e'));
    }
  }
}
