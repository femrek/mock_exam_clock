import 'dart:async';

import 'package:exam_clock/config/env/app_env.dart';
import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/data/network/invoker/logger_network_invoker.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/logging_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Callback that stops the currently active logging pipeline.
typedef LoggingStopper = Future<void> Function();

/// Factory that initializes and starts remote logging, returning a stopper.
typedef RemoteLoggingFactory =
    Future<LoggingStopper> Function(
      RemoteLoggingConfig config,
      LoggerNetworkInvoker invoker,
    );

/// Factory that initializes local-only console logging, returning a stopper.
typedef LocalLoggingFactory =
    Future<LoggingStopper> Function(LocalLoggingConfig config);

enum _LoggingMode { remote, localOnly }

/// Manages the `flutter_remote_logging` pipeline lifecycle, switching between
/// remote forwarding (`initRemote`) and console-only logging (`initLocalOnly`)
/// based on user consent.
@Singleton(as: LoggingRepository)
class LoggingRepositoryImpl
    with LoggerMixin<LoggingRepositoryImpl>
    implements LoggingRepository {
  new(
    this._invoker,
    this._appEnv, {
    RemoteLoggingFactory? remoteLoggingFactory,
    LocalLoggingFactory? localLoggingFactory,
  }) : _remoteLoggingFactory =
           remoteLoggingFactory ?? _defaultRemoteLoggingFactory,
       _localLoggingFactory =
           localLoggingFactory ?? _defaultLocalLoggingFactory;

  /// Pre-resolved Injectable factory that initializes the logging pipeline
  /// using the persisted `allowRemoteLogging` setting before app startup.
  @preResolve
  @factoryMethod
  static Future<LoggingRepositoryImpl> create(
    LoggerNetworkInvoker invoker,
    AppEnv appEnv,
    SettingsRepository settingsRepository,
  ) async {
    final repository = LoggingRepositoryImpl(invoker, appEnv);
    final settingsResult = await settingsRepository.getSettings();
    final allowRemoteLogging = settingsResult.fold(
      (_) => const AppSettings().allowRemoteLogging,
      (settings) => settings.allowRemoteLogging,
    );
    await repository.setRemoteLoggingEnabled(
      allowRemoteLogging: allowRemoteLogging,
    );
    return repository;
  }

  final LoggerNetworkInvoker _invoker;
  final AppEnv _appEnv;
  final RemoteLoggingFactory _remoteLoggingFactory;
  final LocalLoggingFactory _localLoggingFactory;

  _LoggingMode? _currentMode;
  LoggingStopper? _activeStopper;
  Future<void> _pendingTransition = Future<void>.value();

  @override
  Future<Either<Failure, Unit>> setRemoteLoggingEnabled({
    required bool allowRemoteLogging,
  }) {
    final completer = Completer<Either<Failure, Unit>>();
    _pendingTransition = _pendingTransition.then((_) async {
      final result = await _applyMode(
        allowRemoteLogging ? _LoggingMode.remote : _LoggingMode.localOnly,
      );
      completer.complete(result);
    });
    return completer.future;
  }

  Future<Either<Failure, Unit>> _applyMode(_LoggingMode targetMode) async {
    if (_currentMode == targetMode) {
      return const Right(unit);
    }

    try {
      final previousStopper = _activeStopper;
      if (previousStopper != null) {
        await previousStopper();
        _activeStopper = null;
        _currentMode = null;
      }

      if (targetMode == _LoggingMode.remote) {
        _activeStopper = await _remoteLoggingFactory(
          RemoteLoggingConfig(
            gatewayUrl: _appEnv.loggerServerUrl,
            channelId: _appEnv.loggerChannel,
          ),
          _invoker,
        );
      } else {
        _activeStopper = await _localLoggingFactory(const LocalLoggingConfig());
      }

      _currentMode = targetMode;
      log.info('Logging pipeline switched to ${targetMode.name}');
      return const Right(unit);
    } on Object catch (e, s) {
      log.severe(
        'Failed to switch logging pipeline to ${targetMode.name}',
        e,
        s,
      );
      return Left(
        UnknownFailure('Failed to configure logging pipeline: $e'),
      );
    }
  }

  static Future<LoggingStopper> _defaultRemoteLoggingFactory(
    RemoteLoggingConfig config,
    LoggerNetworkInvoker invoker,
  ) async {
    final logger = await FlutterRemoteLogging.initRemote(
      remoteLoggingConfig: config,
    );
    unawaited(logger.start(invoker));
    return () => logger.stop(flush: false);
  }

  static Future<LoggingStopper> _defaultLocalLoggingFactory(
    LocalLoggingConfig config,
  ) async {
    final logger = await FlutterRemoteLogging.initLocalOnly(
      localLoggingConfig: config,
    );
    return () async => logger.stop();
  }
}
