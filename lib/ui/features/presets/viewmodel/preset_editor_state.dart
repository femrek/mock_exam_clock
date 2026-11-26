import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_reminder.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'preset_editor_state.freezed.dart';

/// Immutable UI state for creating or editing a custom exam preset.
@freezed
abstract class PresetEditorState with _$PresetEditorState {
  const factory({
    required String presetId,
    required bool isEditing,
    @Default('') String name,
    @Default(ExamTime(hour: 10, minute: 15)) ExamTime startTime,
    @Default(ExamTime(hour: 12, minute: 15)) ExamTime endTime,
    @Default(<ExamReminder>[]) List<ExamReminder> reminders,
    @Default(false) bool isSaving,
    @Default(false) bool isSaved,
    Failure? failure,
  }) = _PresetEditorState;
}
