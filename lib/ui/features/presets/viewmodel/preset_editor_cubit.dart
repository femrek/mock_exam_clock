import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_reminder.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:exam_clock/domain/use_cases/presets/save_exam_preset_use_case.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/preset_editor_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

/// State controller for creating and editing a custom exam preset.
@injectable
class PresetEditorCubit extends Cubit<PresetEditorState>
    with LoggerMixin<PresetEditorCubit> {
  new(this._saveExamPresetUseCase, this._uuid)
    : super(PresetEditorState(presetId: _uuid.v4(), isEditing: false));

  final SaveExamPresetUseCase _saveExamPresetUseCase;
  final Uuid _uuid;

  /// Initializes the editor for creating a new preset or editing
  /// [initialPreset].
  void initialize(ExamPreset? initialPreset) {
    if (initialPreset == null) {
      log.info('Initialized PresetEditorCubit for new preset');
      emit(
        PresetEditorState(
          presetId: _uuid.v4(),
          isEditing: false,
          reminders: [
            ExamReminder(id: _uuid.v4(), minutesBeforeEnd: 15),
            ExamReminder(id: _uuid.v4(), minutesBeforeEnd: 5),
          ],
        ),
      );
      return;
    }

    log.info(
      'Initialized PresetEditorCubit for editing "${initialPreset.name}"',
    );
    emit(
      PresetEditorState(
        presetId: initialPreset.id,
        isEditing: true,
        name: initialPreset.name,
        startTime: initialPreset.startTime,
        endTime: initialPreset.endTime,
        reminders: List<ExamReminder>.from(initialPreset.reminders),
      ),
    );
  }

  /// Updates the preset name field.
  void setName(String name) {
    emit(state.copyWith(name: name, failure: null));
  }

  /// Updates the preset start time.
  void setStartTime(ExamTime time) {
    emit(state.copyWith(startTime: time, failure: null));
  }

  /// Updates the preset end time.
  void setEndTime(ExamTime time) {
    emit(state.copyWith(endTime: time, failure: null));
  }

  /// Adds a reminder [minutesBeforeEnd] if not already present.
  void addReminder(int minutesBeforeEnd) {
    if (minutesBeforeEnd <= 0) {
      return;
    }
    final alreadyExists = state.reminders.any(
      (r) => r.minutesBeforeEnd == minutesBeforeEnd,
    );
    if (alreadyExists) {
      return;
    }
    final updated = [
      ...state.reminders,
      ExamReminder(id: _uuid.v4(), minutesBeforeEnd: minutesBeforeEnd),
    ]..sort((a, b) => b.minutesBeforeEnd.compareTo(a.minutesBeforeEnd));
    emit(state.copyWith(reminders: updated, failure: null));
  }

  /// Removes a reminder by its [reminderId].
  void removeReminder(String reminderId) {
    final updated = state.reminders.where((r) => r.id != reminderId).toList();
    emit(state.copyWith(reminders: updated, failure: null));
  }

  /// Validates and persists the exam preset.
  Future<void> save() async {
    emit(state.copyWith(isSaving: true, failure: null));

    final preset = ExamPreset(
      id: state.presetId,
      name: state.name,
      startTime: state.startTime,
      endTime: state.endTime,
      reminders: state.reminders,
    );

    final result = await _saveExamPresetUseCase(preset);
    result.fold(
      (failure) {
        log.warning('Failed to save preset: ${failure.message}');
        emit(state.copyWith(isSaving: false, failure: failure));
      },
      (_) {
        log.info('Preset saved successfully: ${preset.name}');
        emit(state.copyWith(isSaving: false, isSaved: true));
      },
    );
  }
}
