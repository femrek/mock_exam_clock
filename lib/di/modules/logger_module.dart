import 'dart:async';

import 'package:exam_clock/config/env/app_env.dart';
import 'package:exam_clock/data/network/invoker/logger_network_invoker.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:injectable/injectable.dart';

/// Injectable module registering the `flutter_remote_logging` pipeline.
@module
abstract class LoggerModule {
  @preResolve
  @singleton
  Future<RemoteLogging> initRemoteLogging(
    LoggerNetworkInvoker invoker,
    AppEnv appEnv,
  ) async {
    final logger = await FlutterRemoteLogging.initRemote(
      remoteLoggingConfig: RemoteLoggingConfig(
        gatewayUrl: appEnv.loggerServerUrl,
        channelId: appEnv.loggerChannel,
        enableRemoteLogging: appEnv.enableRemoteLogging,
      ),
    );

    unawaited(logger.start(invoker));

    return logger;
  }
}
