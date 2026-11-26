import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Applies device controls (keep-screen-on, Android DND) when an exam starts.
@injectable
class StartExamSessionUseCase with LoggerMixin<StartExamSessionUseCase> {
  new(this._settingsRepository, this._deviceControlRepository);

  final SettingsRepository _settingsRepository;
  final DeviceControlRepository _deviceControlRepository;

  Future<Either<Failure, Unit>> call() async {
    log.info('Applying device controls for exam session start');
    final settingsResult = await _settingsRepository.getSettings();
    return await settingsResult.fold(Left.new, (settings) async {
      if (settings.keepScreenOn) {
        await _deviceControlRepository.setKeepScreenOn(enabled: true);
      }

      if (settings.doNotDisturbDuringSession) {
        final supportedResult = await _deviceControlRepository
            .isDoNotDisturbSupported();
        final isSupported = supportedResult.getOrElse((_) => false);
        if (isSupported) {
          final permissionResult = await _deviceControlRepository
              .hasDoNotDisturbPermission();
          final hasPermission = permissionResult.getOrElse((_) => false);
          if (hasPermission) {
            final dndResult = await _deviceControlRepository.setDoNotDisturb(
              enabled: true,
            );
            dndResult.fold(
              (failure) =>
                  log.warning('Failed to enable DND: ${failure.message}'),
              (_) => log.info('Enabled Do Not Disturb for exam session'),
            );
          } else {
            log.warning(
              'DND enabled in settings but system permission not granted',
            );
          }
        }
      }

      return const Right(unit);
    });
  }
}
