import 'dart:async';

import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/routing/app_router.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_cubit.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_state.dart';
import 'package:exam_clock/ui/core/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

/// Root Material widget configuring routing, global settings, theming, and
/// localization.
class AppRoot extends StatelessWidget {
  const new({required this.router, super.key});

  final AppRouter router;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SettingsCubit>(
      create: (_) {
        final cubit = GetIt.I<SettingsCubit>();
        unawaited(cubit.load());
        return cubit;
      },
      child: _AppRootView(router: router),
    );
  }
}

class _AppRootView extends StatelessWidget {
  const new({required this.router});

  final AppRouter router;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return BlocSelector<SettingsCubit, SettingsState, ThemeMode>(
      selector: (state) => switch (state.settings.themePreference) {
        AppThemePreference.system => ThemeMode.system,
        AppThemePreference.light => ThemeMode.light,
        AppThemePreference.dark => ThemeMode.dark,
      },
      builder: (context, themeMode) {
        return MaterialApp.router(
          title: translations.app.title,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          locale: TranslationProvider.of(context).flutterLocale,
          supportedLocales: AppLocaleUtils.supportedLocales,
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          routerConfig: router.config(),
        );
      },
    );
  }
}
