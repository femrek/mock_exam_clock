import 'package:bloc_test/bloc_test.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:exam_clock/domain/use_cases/presets/delete_exam_preset_use_case.dart';
import 'package:exam_clock/domain/use_cases/presets/get_exam_presets_use_case.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/presets_cubit.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/presets_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetExamPresetsUseCase extends Mock implements GetExamPresetsUseCase;

class _MockDeleteExamPresetUseCase extends Mock
    implements DeleteExamPresetUseCase;

void main() {
  late _MockGetExamPresetsUseCase getPresets;
  late _MockDeleteExamPresetUseCase deletePreset;

  const official = ExamPreset(
    id: 'official_tyt',
    name: 'TYT',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 13, minute: 0),
    reminders: [],
    isOfficial: true,
  );
  const custom = ExamPreset(
    id: 'custom_1',
    name: 'Mock 1',
    startTime: ExamTime(hour: 14, minute: 0),
    endTime: ExamTime(hour: 15, minute: 0),
    reminders: [],
  );

  setUp(() {
    getPresets = _MockGetExamPresetsUseCase();
    deletePreset = _MockDeleteExamPresetUseCase();
  });

  blocTest<PresetsCubit, PresetsState>(
    'separates official and custom presets on load',
    build: () {
      when(() => getPresets())
          .thenAnswer((_) async => const Right([official, custom]));
      return PresetsCubit(getPresets, deletePreset);
    },
    act: (cubit) => cubit.loadPresets(),
    expect: () => [
      const PresetsState.loaded(
        officialPresets: [official],
        customPresets: [custom],
      ),
    ],
  );
}
