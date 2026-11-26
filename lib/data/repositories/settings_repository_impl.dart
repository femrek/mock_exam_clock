import 'dart:convert';

import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/data/mappers/app_settings_mapper.dart';
import 'package:exam_clock/data/models/app_settings_entity.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// `SharedPreferences`-backed implementation of [SettingsRepository].
@LazySingleton(as: SettingsRepository)
class SettingsRepositoryImpl
    with LoggerMixin<SettingsRepositoryImpl>
    implements SettingsRepository {
  new(this._preferences);

  static const String _storageKey = 'app_settings_v1';

  final SharedPreferences _preferences;

  @override
  Future<Either<Failure, AppSettings>> getSettings() async {
    try {
      final raw = _preferences.getString(_storageKey);
      if (raw == null || raw.isEmpty) {
        log.fine('No stored settings found; returning defaults');
        return const Right(AppSettings());
      }
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final entity = AppSettingsEntity.fromJson(decoded);
      return Right(AppSettingsMapper.toDomain(entity));
    } on Exception catch (e, s) {
      log.severe('Failed to read settings from SharedPreferences', e, s);
      return Left(StorageFailure('Failed to read settings: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveSettings(AppSettings settings) async {
    try {
      final entity = AppSettingsMapper.toEntity(settings);
      final encoded = jsonEncode(entity.toJson());
      await _preferences.setString(_storageKey, encoded);
      log.fine('Persisted application settings');
      return const Right(unit);
    } on Exception catch (e, s) {
      log.severe('Failed to persist settings to SharedPreferences', e, s);
      return Left(StorageFailure('Failed to save settings: $e'));
    }
  }
}
