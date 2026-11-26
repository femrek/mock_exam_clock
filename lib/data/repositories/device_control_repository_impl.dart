import 'package:audioplayers/audioplayers.dart';
import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:vibration/vibration.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// Platform implementation of [DeviceControlRepository] bridging wakelock,
/// audio chime playback, vibration, and the Android DND `MethodChannel`.
@LazySingleton(as: DeviceControlRepository)
class DeviceControlRepositoryImpl
    with LoggerMixin<DeviceControlRepositoryImpl>
    implements DeviceControlRepository {
  new(this._audioPlayer);

  static const MethodChannel _dndChannel = MethodChannel(
    'dev.femrek.exam_clock/dnd',
  );
  static const String _alertAssetPath = 'sounds/exam_alert.wav';
  static const List<int> _vibrationPattern = [0, 250, 150, 250];

  final AudioPlayer _audioPlayer;

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<Either<Failure, Unit>> setKeepScreenOn({required bool enabled}) async {
    try {
      await WakelockPlus.toggle(enable: enabled);
      log.info('Keep screen on set to: $enabled');
      return const Right(unit);
    } on Exception catch (e, s) {
      log.warning('Failed to toggle wakelock ($enabled)', e, s);
      return Left(PlatformFailure('Failed to update screen wakelock: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> isDoNotDisturbSupported() async {
    if (!_isAndroid) {
      return const Right(false);
    }
    try {
      final supported =
          await _dndChannel.invokeMethod<bool>('isSupported') ?? false;
      return Right(supported);
    } on MissingPluginException {
      return const Right(false);
    } on PlatformException catch (e, s) {
      log.warning('Failed to query DND support', e, s);
      return const Right(false);
    }
  }

  @override
  Future<Either<Failure, bool>> hasDoNotDisturbPermission() async {
    if (!_isAndroid) {
      return const Right(false);
    }
    try {
      final granted =
          await _dndChannel.invokeMethod<bool>('hasPermission') ?? false;
      return Right(granted);
    } on PlatformException catch (e, s) {
      log.warning('Failed to check DND permission', e, s);
      return Left(PlatformFailure('Failed to check DND permission: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> requestDoNotDisturbPermission() async {
    if (!_isAndroid) {
      return const Right(unit);
    }
    try {
      await _dndChannel.invokeMethod<void>('requestPermission');
      return const Right(unit);
    } on PlatformException catch (e, s) {
      log.warning('Failed to open DND permission settings', e, s);
      return Left(PlatformFailure('Failed to request DND permission: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> setDoNotDisturb({required bool enabled}) async {
    if (!_isAndroid) {
      return const Right(unit);
    }
    try {
      await _dndChannel.invokeMethod<void>('setEnabled', {'enabled': enabled});
      log.info('Android Do Not Disturb set to: $enabled');
      return const Right(unit);
    } on PlatformException catch (e, s) {
      log.warning('Failed to set Android DND ($enabled)', e, s);
      return Left(PlatformFailure('Failed to update Do Not Disturb: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> triggerAlert(AlertFeedbackMode mode) async {
    if (mode == AlertFeedbackMode.silent) {
      return const Right(unit);
    }

    try {
      final playSound =
          mode == AlertFeedbackMode.sound || mode == AlertFeedbackMode.both;
      final shouldVibrate =
          mode == AlertFeedbackMode.vibration || mode == AlertFeedbackMode.both;

      if (playSound) {
        await _audioPlayer.stop();
        await _audioPlayer.play(AssetSource(_alertAssetPath));
      }

      if (shouldVibrate) {
        final hasVibrator = await Vibration.hasVibrator();
        if (hasVibrator) {
          await Vibration.vibrate(pattern: _vibrationPattern);
        } else {
          await HapticFeedback.heavyImpact();
        }
      }

      return const Right(unit);
    } on Exception catch (e, s) {
      log.warning('Failed to trigger exam alert (${mode.name})', e, s);
      return Left(PlatformFailure('Failed to trigger exam alert: $e'));
    }
  }
}
