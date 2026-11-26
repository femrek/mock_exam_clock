import 'package:envied/envied.dart';
import 'package:exam_clock/config/env/app_env.dart';
import 'package:injectable/injectable.dart';

part 'dev_env.g.dart';

@dev
@Singleton(as: AppEnv)
@Envied(path: '.env.dev')
final class DevEnv implements AppEnv {
  @override
  @EnviedField(varName: 'LOGGER_SERVER_URL')
  final String loggerServerUrl = _DevEnv.loggerServerUrl;

  @override
  @EnviedField(varName: 'LOGGER_CHANNEL')
  final String loggerChannel = _DevEnv.loggerChannel;

  @override
  @EnviedField(varName: 'ENABLE_REMOTE_LOGGING')
  final bool enableRemoteLogging = _DevEnv.enableRemoteLogging;
}
