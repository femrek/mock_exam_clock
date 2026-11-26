/// Abstract environment configuration contract injected via DI.
abstract class AppEnv {
  String get loggerServerUrl;
  String get loggerChannel;
  bool get enableRemoteLogging;
}
