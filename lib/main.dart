import 'dart:async';

import 'package:exam_clock/config/app_init.dart';
import 'package:exam_clock/di/injection.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/routing/app_router.dart';
import 'package:exam_clock/ui/core/app_root.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:injectable/injectable.dart';

const String _envOverride = String.fromEnvironment('ENV');

String get _envName => _envOverride.isNotEmpty
    ? _envOverride
    : (kReleaseMode ? Environment.prod : Environment.dev);

void main() {
  unawaited(
    runZonedGuarded(
      () async {
        WidgetsFlutterBinding.ensureInitialized();
        await LocaleSettings.useDeviceLocale();
        await AppInit().init(_envName);
        runApp(TranslationProvider(child: AppRoot(router: getIt<AppRouter>())));
      },
      (error, stackTrace) {
        Logger('main')
            .severe('Uncaught error in runZonedGuarded', error, stackTrace);
      },
    ),
  );
}
