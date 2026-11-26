import 'dart:convert';

import 'package:exam_clock/data/models/exam_preset_entity.dart';
import 'package:exam_clock/data/models/exam_reminder_dto.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_reminder.dart';
import 'package:exam_clock/domain/models/exam_time.dart';

/// Maps between [ExamPresetEntity] (ObjectBox) and [ExamPreset] (Domain).
abstract final class ExamPresetMapper {
  /// Converts a persisted [entity] into a pure-Dart [ExamPreset].
  static ExamPreset toDomain(ExamPresetEntity entity) {
    final decoded = jsonDecode(entity.remindersJson) as List<dynamic>;
    final reminders = decoded
        .map((item) => ExamReminderDto.fromJson(item as Map<String, dynamic>))
        .map(
          (dto) => ExamReminder(
            id: dto.id,
            minutesBeforeEnd: dto.minutesBeforeEnd,
            customLabel: dto.customLabel,
          ),
        )
        .toList();

    return ExamPreset(
      id: entity.presetId,
      name: entity.name,
      startTime: ExamTime(hour: entity.startHour, minute: entity.startMinute),
      endTime: ExamTime(hour: entity.endHour, minute: entity.endMinute),
      reminders: reminders,
    );
  }

  /// Converts a domain [preset] into an [ExamPresetEntity], optionally
  /// preserving [existing] ObjectBox metadata (`obxId`, `createdAt`).
  static ExamPresetEntity toEntity(
    ExamPreset preset, {
    ExamPresetEntity? existing,
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now();
    final remindersJson = jsonEncode(
      preset.reminders
          .map(
            (r) => ExamReminderDto(
              id: r.id,
              minutesBeforeEnd: r.minutesBeforeEnd,
              customLabel: r.customLabel,
            ).toJson(),
          )
          .toList(),
    );

    return ExamPresetEntity(
      obxId: existing?.obxId ?? 0,
      presetId: preset.id,
      name: preset.name,
      startHour: preset.startTime.hour,
      startMinute: preset.startTime.minute,
      endHour: preset.endTime.hour,
      endMinute: preset.endTime.minute,
      remindersJson: remindersJson,
      createdAt: existing?.createdAt ?? timestamp,
      updatedAt: timestamp,
    );
  }
}
