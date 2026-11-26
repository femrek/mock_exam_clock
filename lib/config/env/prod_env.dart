import 'package:envied/envied.dart';
import 'package:exam_clock/config/env/app_env.dart';
import 'package:injectable/injectable.dart';

part 'prod_env.g.dart';

@prod
@Singleton(as: AppEnv)
@Envied(path: '.env.prod')
final class ProdEnv implements AppEnv {
  @override
  @EnviedField(varName: 'LOGGER_SERVER_URL')
  final String loggerServerUrl = _ProdEnv.loggerServerUrl;

  @override
  @EnviedField(varName: 'LOGGER_CHANNEL')
  final String loggerChannel = _ProdEnv.loggerChannel;

  @override
  @EnviedField(varName: 'ENABLE_REMOTE_LOGGING')
  final bool enableRemoteLogging = _ProdEnv.enableRemoteLogging;
}
