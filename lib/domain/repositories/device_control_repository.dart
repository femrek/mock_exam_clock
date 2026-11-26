import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for platform-level device capabilities (wakelock, DND, alerts).
abstract interface class DeviceControlRepository {
  /// Enables or disables keeping the device screen awake.
  Future<Either<Failure, Unit>> setKeepScreenOn({required bool enabled});

  /// Returns `true` if the current platform supports programmatic DND control.
  Future<Either<Failure, bool>> isDoNotDisturbSupported();

  /// Returns `true` if the app currently holds system DND access permission.
  Future<Either<Failure, bool>> hasDoNotDisturbPermission();

  /// Opens the platform permission screen for Do Not Disturb access.
  Future<Either<Failure, Unit>> requestDoNotDisturbPermission();

  /// Enables or restores system Do Not Disturb mode.
  Future<Either<Failure, Unit>> setDoNotDisturb({required bool enabled});

  /// Triggers an alert sound and/or vibration according to [mode].
  Future<Either<Failure, Unit>> triggerAlert(AlertFeedbackMode mode);
}
