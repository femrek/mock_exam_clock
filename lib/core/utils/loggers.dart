import 'dart:developer' as developer;

import 'package:flutter_remote_logging/flutter_remote_logging.dart';

/// Detached local-only logger for developer console diagnostics.
///
/// Records emitted here are never forwarded to the remote logging pipeline.
final Logger appLocalLogger = AppLocalLogger._new().log;

/// Detached local-only logger dedicated to `LoggerNetworkInvoker` to prevent
/// recursive log loops when network errors occur while shipping logs.
final Logger loggerNetworkInvokerLogger =
    LoggerNetworkInvokerLocalLogger._new().log;

final class AppLocalLogger {
  factory _new() => _instance ??= AppLocalLogger._internal();

  new _internal() {
    log = Logger.detached('AppLocal')
      ..level = Level.ALL
      ..onRecord.listen(_printRecord);
  }

  static AppLocalLogger? _instance;

  late final Logger log;
}

final class LoggerNetworkInvokerLocalLogger {
  factory _new() => _instance ??= LoggerNetworkInvokerLocalLogger._internal();

  new _internal() {
    log = Logger.detached('LoggerNetworkInvoker')
      ..level = Level.ALL
      ..onRecord.listen(_printRecord);
  }

  static LoggerNetworkInvokerLocalLogger? _instance;

  late final Logger log;
}

void _printRecord(LogRecord record) {
  final level = record.level.name.padRight(7);
  developer.log(
    '[${record.time.toIso8601String()}] $level ${record.message}',
    name: record.loggerName,
    level: record.level.value,
    error: record.error,
    stackTrace: record.stackTrace,
  );
}
