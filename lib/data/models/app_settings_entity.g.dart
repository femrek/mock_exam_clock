// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSettingsEntity _$AppSettingsEntityFromJson(Map<String, dynamic> json) =>
    AppSettingsEntity(
      alertFeedbackMode: json['alertFeedbackMode'] as String,
      themePreference: json['themePreference'] as String,
      languagePreference: json['languagePreference'] as String,
      keepScreenOn: json['keepScreenOn'] as bool,
      doNotDisturbDuringSession: json['doNotDisturbDuringSession'] as bool,
      allowRemoteLogging: json['allowRemoteLogging'] as bool? ?? false,
    );

Map<String, dynamic> _$AppSettingsEntityToJson(AppSettingsEntity instance) =>
    <String, dynamic>{
      'alertFeedbackMode': instance.alertFeedbackMode,
      'themePreference': instance.themePreference,
      'languagePreference': instance.languagePreference,
      'keepScreenOn': instance.keepScreenOn,
      'doNotDisturbDuringSession': instance.doNotDisturbDuringSession,
      'allowRemoteLogging': instance.allowRemoteLogging,
    };
