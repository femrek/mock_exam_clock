import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';

/// Controls how exam reminders and completion events notify the user.
enum AlertFeedbackMode { sound, vibration, both, silent }

/// User-selected theme mode preference.
enum AppThemePreference { system, light, dark }

/// User-selected app display language preference.
enum AppLanguagePreference { system, en, tr }

/// Immutable application settings persisted locally.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory({
    @Default(AlertFeedbackMode.both) AlertFeedbackMode alertFeedbackMode,
    @Default(AppThemePreference.system) AppThemePreference themePreference,
    @Default(AppLanguagePreference.system)
    AppLanguagePreference languagePreference,
    @Default(true) bool keepScreenOn,
    @Default(false) bool doNotDisturbDuringSession,
    @Default(false) bool allowRemoteLogging,
  }) = _AppSettings;
}
