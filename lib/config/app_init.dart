import 'package:exam_clock/di/injection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';

/// Orchestrates application startup initialization after Flutter bindings and
/// locale setup are ready.
class AppInit with LoggerMixin<AppInit> {
  /// Configures dependency injection, remote/local logging, and framework
  /// error hooks for the given [environment].
  Future<void> init(String environment) async {
    await configureDependencies(environment);

    FlutterError.onError = (details) {
      log.severe('Uncaught Flutter error', details.exception, details.stack);
    };

    log.config('App initialized (env: $environment)');
  }
}
