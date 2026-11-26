import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Snapshot of platform Do Not Disturb support and permission state.
typedef DndStatus = ({bool isSupported, bool hasPermission});

/// Checks whether Do Not Disturb control is supported and permitted.
@injectable
class GetDndStatusUseCase with LoggerMixin<GetDndStatusUseCase> {
  new(this._deviceControlRepository);

  final DeviceControlRepository _deviceControlRepository;

  Future<Either<Failure, DndStatus>> call() async {
    final supportedResult = await _deviceControlRepository
        .isDoNotDisturbSupported();
    return await supportedResult.fold(Left.new, (isSupported) async {
      if (!isSupported) {
        log.fine('DND control not supported on this platform');
        return const Right((isSupported: false, hasPermission: false));
      }

      final permissionResult = await _deviceControlRepository
          .hasDoNotDisturbPermission();
      return permissionResult.map(
        (hasPermission) => (isSupported: true, hasPermission: hasPermission),
      );
    });
  }
}
