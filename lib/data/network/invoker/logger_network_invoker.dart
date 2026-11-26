import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:dio/dio.dart';
import 'package:exam_clock/config/env/app_env.dart';
import 'package:exam_clock/core/utils/loggers.dart';
import 'package:injectable/injectable.dart';

/// Dedicated network invoker used solely by `flutter_remote_logging`.
///
/// Uses a detached local logger to avoid recursive log forwarding loops on
/// transport errors.
@singleton
class LoggerNetworkInvoker extends DioNetworkInvoker {
  new(AppEnv appEnv)
    : super(
        dio: Dio(
          BaseOptions(
            baseUrl: appEnv.loggerServerUrl,
            responseType: ResponseType.plain,
          ),
        ),
        networkLoggerStrategy: DefaultNetworkLogger(
          logger: loggerNetworkInvokerLogger,
        ),
      );
}
