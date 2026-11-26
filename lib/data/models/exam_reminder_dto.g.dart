// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_reminder_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExamReminderDto _$ExamReminderDtoFromJson(Map<String, dynamic> json) =>
    ExamReminderDto(
      id: json['id'] as String,
      minutesBeforeEnd: (json['minutesBeforeEnd'] as num).toInt(),
      customLabel: json['customLabel'] as String?,
    );

Map<String, dynamic> _$ExamReminderDtoToJson(ExamReminderDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'minutesBeforeEnd': instance.minutesBeforeEnd,
      'customLabel': instance.customLabel,
    };
