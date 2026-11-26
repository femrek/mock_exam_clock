import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Loads persisted application settings and synchronizes keep-screen-on state.
@injectable
class GetSettingsUseCase with LoggerMixin<GetSettingsUseCase> {
  new(this._settingsRepository, this._deviceControlRepository);

  final SettingsRepository _settingsRepository;
  final DeviceControlRepository _deviceControlRepository;

  Future<Either<Failure, AppSettings>> call() async {
    log.fine('Loading application settings');
    final result = await _settingsRepository.getSettings();
    return await result.fold(Left.new, (settings) async {
      await _deviceControlRepository.setKeepScreenOn(
        enabled: settings.keepScreenOn,
      );
      return Right(settings);
    });
  }
}
