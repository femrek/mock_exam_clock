import 'package:json_annotation/json_annotation.dart';

part 'exam_reminder_dto.g.dart';

/// JSON-serializable DTO for storing reminders inside `ExamPresetEntity`.
@JsonSerializable()
class ExamReminderDto {
  const new({
    required this.id,
    required this.minutesBeforeEnd,
    this.customLabel,
  });

  factory fromJson(Map<String, dynamic> json) =>
      _$ExamReminderDtoFromJson(json);

  final String id;
  final int minutesBeforeEnd;
  final String? customLabel;

  Map<String, dynamic> toJson() => _$ExamReminderDtoToJson(this);
}
