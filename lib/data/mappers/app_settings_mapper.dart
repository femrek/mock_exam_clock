import 'package:exam_clock/data/models/app_settings_entity.dart';
import 'package:exam_clock/domain/models/app_settings.dart';

/// Maps between [AppSettingsEntity] (SharedPreferences) and [AppSettings].
abstract final class AppSettingsMapper {
  /// Converts a persisted [entity] into a pure-Dart [AppSettings].
  static AppSettings toDomain(AppSettingsEntity entity) {
    final alertMode = AlertFeedbackMode.values.firstWhere(
      (value) => value.name == entity.alertFeedbackMode,
      orElse: () => AlertFeedbackMode.both,
    );
    final themePref = AppThemePreference.values.firstWhere(
      (value) => value.name == entity.themePreference,
      orElse: () => AppThemePreference.system,
    );
    final langPref = AppLanguagePreference.values.firstWhere(
      (value) => value.name == entity.languagePreference,
      orElse: () => AppLanguagePreference.system,
    );

    return AppSettings(
      alertFeedbackMode: alertMode,
      themePreference: themePref,
      languagePreference: langPref,
      keepScreenOn: entity.keepScreenOn,
      doNotDisturbDuringSession: entity.doNotDisturbDuringSession,
      allowRemoteLogging: entity.allowRemoteLogging,
    );
  }

  /// Converts domain [settings] into a JSON-serializable [AppSettingsEntity].
  static AppSettingsEntity toEntity(AppSettings settings) {
    return AppSettingsEntity(
      alertFeedbackMode: settings.alertFeedbackMode.name,
      themePreference: settings.themePreference.name,
      languagePreference: settings.languagePreference.name,
      keepScreenOn: settings.keepScreenOn,
      doNotDisturbDuringSession: settings.doNotDisturbDuringSession,
      allowRemoteLogging: settings.allowRemoteLogging,
    );
  }
}
