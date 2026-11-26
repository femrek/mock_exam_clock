import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'presets_state.freezed.dart';

/// Immutable UI state for the Exam Presets drawer.
@freezed
sealed class PresetsState with _$PresetsState {
  const factory loading() = PresetsLoading;

  const factory loaded({
    required List<ExamPreset> officialPresets,
    required List<ExamPreset> customPresets,
    Failure? actionFailure,
  }) = PresetsLoaded;

  const factory failure(Failure failure) = PresetsFailure;
}
