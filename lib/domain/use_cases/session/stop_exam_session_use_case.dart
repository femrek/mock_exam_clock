import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Restores device controls (such as Android DND) when an exam session ends.
///
/// Unconditionally asks the platform layer to restore DND when supported and
/// permitted; the platform layer tracks whether the app itself activated DND
/// so manual user DND is never touched.
@injectable
class StopExamSessionUseCase with LoggerMixin<StopExamSessionUseCase> {
  new(this._settingsRepository, this._deviceControlRepository);

  final SettingsRepository _settingsRepository;
  final DeviceControlRepository _deviceControlRepository;

  Future<Either<Failure, Unit>> call() async {
    log.info('Restoring device controls after exam session stop');

    final supportedResult = await _deviceControlRepository
        .isDoNotDisturbSupported();
    final isSupported = supportedResult.getOrElse((_) => false);
    if (isSupported) {
      final permissionResult = await _deviceControlRepository
          .hasDoNotDisturbPermission();
      final hasPermission = permissionResult.getOrElse((_) => false);
      if (hasPermission) {
        final dndResult = await _deviceControlRepository.setDoNotDisturb(
          enabled: false,
        );
        dndResult.fold(
          (failure) => log.warning('Failed to restore DND: ${failure.message}'),
          (_) => log.info('Requested Do Not Disturb restoration'),
        );
      }
    }

    final settingsResult = await _settingsRepository.getSettings();
    return await settingsResult.fold(Left.new, (settings) async {
      await _deviceControlRepository.setKeepScreenOn(
        enabled: settings.keepScreenOn,
      );
      return const Right(unit);
    });
  }
}
