import 'dart:async';

import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/use_cases/session/get_dnd_status_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/request_dnd_permission_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/trigger_exam_alert_use_case.dart';
import 'package:exam_clock/domain/use_cases/settings/get_settings_use_case.dart';
import 'package:exam_clock/domain/use_cases/settings/update_settings_use_case.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:injectable/injectable.dart';

/// Global settings controller driving theme, locale, keep-screen-on, alerts,
/// and Android Do Not Disturb preferences.
@lazySingleton
class SettingsCubit extends Cubit<SettingsState>
    with LoggerMixin<SettingsCubit> {
  new(
    this._getSettingsUseCase,
    this._updateSettingsUseCase,
    this._getDndStatusUseCase,
    this._requestDndPermissionUseCase,
    this._triggerExamAlertUseCase,
  ) : super(const SettingsState());

  final GetSettingsUseCase _getSettingsUseCase;
  final UpdateSettingsUseCase _updateSettingsUseCase;
  final GetDndStatusUseCase _getDndStatusUseCase;
  final RequestDndPermissionUseCase _requestDndPermissionUseCase;
  final TriggerExamAlertUseCase _triggerExamAlertUseCase;

  /// Loads persisted settings and checks platform DND capability.
  Future<void> load() async {
    log.info('Loading global settings');
    emit(state.copyWith(isLoading: true, failure: null));

    final settingsResult = await _getSettingsUseCase();
    final dndResult = await _getDndStatusUseCase();

    final dndStatus = dndResult.getOrElse(
      (_) => (isSupported: false, hasPermission: false),
    );

    await settingsResult.fold(
      (failure) async {
        log.warning('Failed to load settings: ${failure.message}');
        emit(
          state.copyWith(
            isLoading: false,
            isDndSupported: dndStatus.isSupported,
            hasDndPermission: dndStatus.hasPermission,
            failure: failure,
          ),
        );
      },
      (settings) async {
        await _applyLocale(settings.languagePreference);
        emit(
          state.copyWith(
            settings: settings,
            isLoading: false,
            isDndSupported: dndStatus.isSupported,
            hasDndPermission: dndStatus.hasPermission,
            failure: null,
          ),
        );
      },
    );
  }

  /// Updates the alert feedback mode (sound, vibration, both, silent).
  Future<void> setAlertFeedbackMode(AlertFeedbackMode mode) async {
    await _persist(state.settings.copyWith(alertFeedbackMode: mode));
  }

  /// Updates the theme preference (system, light, dark).
  Future<void> setThemePreference(AppThemePreference theme) async {
    await _persist(state.settings.copyWith(themePreference: theme));
  }

  /// Updates the app language preference and applies it via `slang`.
  Future<void> setLanguagePreference(AppLanguagePreference language) async {
    await _applyLocale(language);
    await _persist(state.settings.copyWith(languagePreference: language));
  }

  /// Toggles keep-screen-on (wakelock).
  Future<void> setKeepScreenOn({required bool enabled}) async {
    await _persist(state.settings.copyWith(keepScreenOn: enabled));
  }

  /// Toggles remote diagnostic log sharing.
  Future<void> setAllowRemoteLogging({required bool enabled}) async {
    await _persist(state.settings.copyWith(allowRemoteLogging: enabled));
  }

  /// Toggles Do Not Disturb during exam sessions (Android only).
  ///
  /// When enabling without system permission, triggers the permission prompt
  /// instead of enabling immediately.
  Future<void> setDoNotDisturbDuringSession({required bool enabled}) async {
    if (!state.isDndSupported) {
      return;
    }

    if (!enabled) {
      await _persist(state.settings.copyWith(doNotDisturbDuringSession: false));
      return;
    }

    final dndResult = await _getDndStatusUseCase();
    final status = dndResult.getOrElse(
      (_) => (isSupported: state.isDndSupported, hasPermission: false),
    );

    if (!status.hasPermission) {
      log.info('DND permission missing; prompting user');
      emit(
        state.copyWith(hasDndPermission: false, showDndPermissionPrompt: true),
      );
      return;
    }

    emit(state.copyWith(hasDndPermission: true));
    await _persist(state.settings.copyWith(doNotDisturbDuringSession: true));
  }

  /// Dismisses the DND permission prompt flag after it has been shown.
  void clearDndPermissionPrompt() {
    if (state.showDndPermissionPrompt) {
      emit(state.copyWith(showDndPermissionPrompt: false));
    }
  }

  /// Opens Android's Do Not Disturb access settings.
  Future<void> requestDndPermission() async {
    emit(state.copyWith(showDndPermissionPrompt: false));
    final result = await _requestDndPermissionUseCase();
    result.fold((failure) => emit(state.copyWith(failure: failure)), (_) {});
  }

  /// Refreshes DND permission status (e.g., when returning from system
  /// settings).
  Future<void> refreshDndStatus({bool enableIfGranted = false}) async {
    if (!state.isDndSupported) {
      return;
    }
    final result = await _getDndStatusUseCase();
    await result.fold((_) async {}, (status) async {
      emit(
        state.copyWith(
          isDndSupported: status.isSupported,
          hasDndPermission: status.hasPermission,
        ),
      );
      if (enableIfGranted &&
          status.hasPermission &&
          !state.settings.doNotDisturbDuringSession) {
        await _persist(
          state.settings.copyWith(doNotDisturbDuringSession: true),
        );
      }
    });
  }

  /// Plays a test alert using the currently selected alert feedback mode.
  Future<void> testAlert() async {
    log.info(
      'Testing alert feedback (${state.settings.alertFeedbackMode.name})',
    );
    final result = await _triggerExamAlertUseCase(
      overrideMode: state.settings.alertFeedbackMode,
    );
    result.fold((failure) => emit(state.copyWith(failure: failure)), (_) {});
  }

  Future<void> _persist(AppSettings updated) async {
    emit(state.copyWith(settings: updated, failure: null));
    final result = await _updateSettingsUseCase(updated);
    result.fold((failure) {
      log.warning('Failed to persist settings: ${failure.message}');
      emit(state.copyWith(failure: failure));
    }, (_) {});
  }

  Future<void> _applyLocale(AppLanguagePreference language) async {
    try {
      switch (language) {
        case AppLanguagePreference.system:
          await LocaleSettings.useDeviceLocale();
        case AppLanguagePreference.en:
          await LocaleSettings.setLocale(AppLocale.en);
        case AppLanguagePreference.tr:
          await LocaleSettings.setLocale(AppLocale.tr);
      }
    } on Exception catch (e, s) {
      log.warning('Failed to switch locale to ${language.name}', e, s);
    }
  }
}
