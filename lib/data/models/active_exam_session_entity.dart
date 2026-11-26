import 'package:json_annotation/json_annotation.dart';

part 'active_exam_session_entity.g.dart';

/// JSON-serializable local entity for an in-progress exam session persisted in
/// `SharedPreferences`.
@JsonSerializable()
class ActiveExamSessionEntity {
  const new({
    required this.presetId,
    required this.isPaused,
    required this.sessionStartedAtMs,
    required this.accumulatedSeconds,
    required this.triggeredReminderIds,
    this.runningSinceMs,
  });

  factory fromJson(Map<String, dynamic> json) =>
      _$ActiveExamSessionEntityFromJson(json);

  final String presetId;
  final bool isPaused;
  final int sessionStartedAtMs;
  final int? runningSinceMs;
  final int accumulatedSeconds;
  final List<String> triggeredReminderIds;

  Map<String, dynamic> toJson() => _$ActiveExamSessionEntityToJson(this);
}
