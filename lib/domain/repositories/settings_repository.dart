import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for reading and persisting application settings.
abstract interface class SettingsRepository {
  /// Loads the persisted [AppSettings], or default values if none are stored.
  Future<Either<Failure, AppSettings>> getSettings();

  /// Persists the updated [settings].
  Future<Either<Failure, Unit>> saveSettings(AppSettings settings);
}
