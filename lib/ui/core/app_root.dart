import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/routing/app_router.dart';
import 'package:exam_clock/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Root Material widget configuring routing, theming, and localization.
class AppRoot extends StatelessWidget {
  const new({required this.router, super.key});

  final AppRouter router;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return MaterialApp.router(
      title: translations.app.title,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: router.config(),
    );
  }
}
