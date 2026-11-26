import 'package:json_annotation/json_annotation.dart';

part 'app_settings_entity.g.dart';

/// JSON-serializable local entity persisted in `SharedPreferences`.
@JsonSerializable()
class AppSettingsEntity {
  const new({
    required this.alertFeedbackMode,
    required this.themePreference,
    required this.languagePreference,
    required this.keepScreenOn,
    required this.doNotDisturbDuringSession,
  });

  factory fromJson(Map<String, dynamic> json) =>
      _$AppSettingsEntityFromJson(json);

  final String alertFeedbackMode;
  final String themePreference;
  final String languagePreference;
  final bool keepScreenOn;
  final bool doNotDisturbDuringSession;

  Map<String, dynamic> toJson() => _$AppSettingsEntityToJson(this);
}
