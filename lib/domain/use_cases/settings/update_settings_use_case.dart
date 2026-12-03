import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:exam_clock/domain/repositories/logging_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Persists updated application settings and applies device-control and
/// logging changes immediately.
@injectable
class UpdateSettingsUseCase with LoggerMixin<UpdateSettingsUseCase> {
  new(
    this._settingsRepository,
    this._deviceControlRepository,
    this._loggingRepository,
  );

  final SettingsRepository _settingsRepository;
  final DeviceControlRepository _deviceControlRepository;
  final LoggingRepository _loggingRepository;

  Future<Either<Failure, Unit>> call(AppSettings settings) async {
    log.info(
      'Updating settings (theme: ${settings.themePreference.name}, '
      'alert: ${settings.alertFeedbackMode.name}, '
      'keepScreenOn: ${settings.keepScreenOn}, '
      'dnd: ${settings.doNotDisturbDuringSession}, '
      'allowRemoteLogging: ${settings.allowRemoteLogging})',
    );
    final saveResult = await _settingsRepository.saveSettings(settings);
    return await saveResult.fold(Left.new, (_) async {
      final wakeResult = await _deviceControlRepository.setKeepScreenOn(
        enabled: settings.keepScreenOn,
      );
      wakeResult.fold(
        (failure) =>
            log.warning('Failed to apply keepScreenOn: ${failure.message}'),
        (_) {},
      );

      if (!settings.doNotDisturbDuringSession) {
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
              (failure) => log.warning(
                'Failed to restore DND on setting disable: '
                '${failure.message}',
              ),
              (_) {},
            );
          }
        }
      }

      final loggingResult = await _loggingRepository.setRemoteLoggingEnabled(
        allowRemoteLogging: settings.allowRemoteLogging,
      );
      loggingResult.fold(
        (failure) => log.warning(
          'Failed to apply remote logging preference: ${failure.message}',
        ),
        (_) {},
      );

      return const Right(unit);
    });
  }
}
