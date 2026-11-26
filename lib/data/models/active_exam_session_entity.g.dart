// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_exam_session_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActiveExamSessionEntity _$ActiveExamSessionEntityFromJson(
  Map<String, dynamic> json,
) => ActiveExamSessionEntity(
  presetId: json['presetId'] as String,
  isPaused: json['isPaused'] as bool,
  sessionStartedAtMs: (json['sessionStartedAtMs'] as num).toInt(),
  accumulatedSeconds: (json['accumulatedSeconds'] as num).toInt(),
  triggeredReminderIds: (json['triggeredReminderIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  runningSinceMs: (json['runningSinceMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$ActiveExamSessionEntityToJson(
  ActiveExamSessionEntity instance,
) => <String, dynamic>{
  'presetId': instance.presetId,
  'isPaused': instance.isPaused,
  'sessionStartedAtMs': instance.sessionStartedAtMs,
  'runningSinceMs': instance.runningSinceMs,
  'accumulatedSeconds': instance.accumulatedSeconds,
  'triggeredReminderIds': instance.triggeredReminderIds,
};
