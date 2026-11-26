import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/use_cases/presets/delete_exam_preset_use_case.dart';
import 'package:exam_clock/domain/use_cases/presets/get_exam_presets_use_case.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/presets_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:injectable/injectable.dart';

/// State controller for listing and soft-deleting exam presets in the drawer.
@injectable
class PresetsCubit extends Cubit<PresetsState> with LoggerMixin<PresetsCubit> {
  new(this._getExamPresetsUseCase, this._deleteExamPresetUseCase)
    : super(const PresetsState.loading());

  final GetExamPresetsUseCase _getExamPresetsUseCase;
  final DeleteExamPresetUseCase _deleteExamPresetUseCase;

  /// Loads official and active custom presets and returns the combined list.
  Future<List<ExamPreset>?> loadPresets() async {
    log.info('Loading exam presets list');
    final result = await _getExamPresetsUseCase();
    return result.fold<List<ExamPreset>?>(
      (failure) {
        log.warning('Failed to load presets: ${failure.message}');
        emit(PresetsState.failure(failure));
        return null;
      },
      (presets) {
        final official = presets.where((p) => p.isOfficial).toList();
        final custom = presets.where((p) => !p.isOfficial).toList();
        emit(
          PresetsState.loaded(officialPresets: official, customPresets: custom),
        );
        return presets;
      },
    );
  }

  /// Soft-deletes a custom [preset] and reloads the list.
  Future<List<ExamPreset>?> deletePreset(ExamPreset preset) async {
    log.info('Deleting custom preset "${preset.name}"');
    final result = await _deleteExamPresetUseCase(preset);
    return await result.fold((failure) async {
      final current = state;
      if (current is PresetsLoaded) {
        emit(current.copyWith(actionFailure: failure));
      }
      return null;
    }, (_) => loadPresets());
  }
}
