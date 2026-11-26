import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Triggers an exam reminder or completion alert using the configured mode.
@injectable
class TriggerExamAlertUseCase with LoggerMixin<TriggerExamAlertUseCase> {
  new(this._settingsRepository, this._deviceControlRepository);

  final SettingsRepository _settingsRepository;
  final DeviceControlRepository _deviceControlRepository;

  /// Triggers an alert using [overrideMode] if provided, otherwise reads from
  /// persisted [AppSettings].
  Future<Either<Failure, Unit>> call({AlertFeedbackMode? overrideMode}) async {
    if (overrideMode != null) {
      log.fine(
        'Triggering exam alert with override mode: ${overrideMode.name}',
      );
      return await _deviceControlRepository.triggerAlert(overrideMode);
    }

    final settingsResult = await _settingsRepository.getSettings();
    return await settingsResult.fold(Left.new, (settings) {
      log.fine(
        'Triggering exam alert with mode: ${settings.alertFeedbackMode.name}',
      );
      return _deviceControlRepository.triggerAlert(settings.alertFeedbackMode);
    });
  }
}
