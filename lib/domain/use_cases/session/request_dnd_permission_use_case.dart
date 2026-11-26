import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Launches the platform Do Not Disturb permission settings screen.
@injectable
class RequestDndPermissionUseCase
    with LoggerMixin<RequestDndPermissionUseCase> {
  new(this._deviceControlRepository);

  final DeviceControlRepository _deviceControlRepository;

  Future<Either<Failure, Unit>> call() {
    log.info('Requesting Do Not Disturb access permission');
    return _deviceControlRepository.requestDoNotDisturbPermission();
  }
}
