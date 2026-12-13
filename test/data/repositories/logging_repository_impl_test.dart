import 'package:exam_clock/config/env/app_env.dart';
import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/data/network/invoker/logger_network_invoker.dart';
import 'package:exam_clock/data/repositories/logging_repository_impl.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockLoggerNetworkInvoker extends Mock implements LoggerNetworkInvoker;

class _FakeAppEnv implements AppEnv {
  @override
  String get loggerServerUrl => 'https://logs.example.com/';

  @override
  String get loggerChannel => 'exam-clock-test';
}

void main() {
  late _MockLoggerNetworkInvoker invoker;
  late _FakeAppEnv appEnv;
  late List<String> events;
  late RemoteLoggingConfig? lastRemoteConfig;

  setUp(() {
    invoker = _MockLoggerNetworkInvoker();
    appEnv = _FakeAppEnv();
    events = <String>[];
    lastRemoteConfig = null;
  });

  LoggingRepositoryImpl buildRepository() {
    return LoggingRepositoryImpl(
      invoker,
      appEnv,
      remoteLoggingFactory: (config, receivedInvoker) async {
        expect(receivedInvoker, same(invoker));
        lastRemoteConfig = config;
        events.add('start_remote');
        return () async => events.add('stop_remote');
      },
      localLoggingFactory: (config) async {
        events.add('start_local');
        return () async => events.add('stop_local');
      },
    );
  }

  test('starts local-only logging when allowRemoteLogging is false', () async {
    final repository = buildRepository();

    final result = await repository.setRemoteLoggingEnabled(
      allowRemoteLogging: false,
    );

    expect(result, const Right<Failure, Unit>(unit));
    expect(events, ['start_local']);
    expect(lastRemoteConfig, isNull);
  });

  test('starts remote logging with AppEnv config when allowed', () async {
    final repository = buildRepository();

    final result = await repository.setRemoteLoggingEnabled(
      allowRemoteLogging: true,
    );

    expect(result, const Right<Failure, Unit>(unit));
    expect(events, ['start_remote']);
    expect(lastRemoteConfig?.gatewayUrl, 'https://logs.example.com/');
    expect(lastRemoteConfig?.channelId, 'exam-clock-test');
    expect(lastRemoteConfig?.enableRemoteLogging, isTrue);
  });

  test(
    'stops previous pipeline when toggling between local and remote',
    () async {
      final repository = buildRepository();

      await repository.setRemoteLoggingEnabled(allowRemoteLogging: false);
      await repository.setRemoteLoggingEnabled(allowRemoteLogging: true);
      await repository.setRemoteLoggingEnabled(allowRemoteLogging: false);

      expect(events, [
        'start_local',
        'stop_local',
        'start_remote',
        'stop_remote',
        'start_local',
      ]);
    },
  );

  test('is idempotent when called repeatedly with the same setting', () async {
    final repository = buildRepository();

    await repository.setRemoteLoggingEnabled(allowRemoteLogging: false);
    await repository.setRemoteLoggingEnabled(allowRemoteLogging: false);
    await repository.setRemoteLoggingEnabled(allowRemoteLogging: true);
    await repository.setRemoteLoggingEnabled(allowRemoteLogging: true);

    expect(events, ['start_local', 'stop_local', 'start_remote']);
  });
}
