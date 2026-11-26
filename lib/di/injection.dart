import 'package:exam_clock/di/injection.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

/// Global service locator instance.
///
/// Direct access is strictly restricted to app startup (`main.dart`) and
/// `<Feature>Page` DI composition-root wrappers.
final GetIt getIt = GetIt.instance;

/// Initializes all registered dependencies for the active [environment].
@InjectableInit()
Future<void> configureDependencies(String environment) async {
  await getIt.init(environment: environment);
}
