import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart';
import 'package:exam_clock/domain/use_cases/presets/delete_exam_preset_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockExamPresetRepository extends Mock implements ExamPresetRepository;

void main() {
  late _MockExamPresetRepository repository;
  late DeleteExamPresetUseCase useCase;

  setUp(() {
    repository = _MockExamPresetRepository();
    useCase = DeleteExamPresetUseCase(repository);
  });

  test('prevents deleting official presets', () async {
    const official = ExamPreset(
      id: 'official_tyt',
      name: 'TYT',
      startTime: ExamTime(hour: 10, minute: 15),
      endTime: ExamTime(hour: 13, minute: 0),
      reminders: [],
      isOfficial: true,
    );

    final result = await useCase(official);
    expect(result.isLeft(), isTrue);
    result.fold(
      (failure) => expect(failure, isA<ValidationFailure>()),
      (_) => fail('Expected ValidationFailure'),
    );
    verifyNever(() => repository.deletePreset(any()));
  });

  test('delegates soft delete for custom presets', () async {
    when(() => repository.deletePreset('custom-1'))
        .thenAnswer((_) async => const Right(unit));

    const custom = ExamPreset(
      id: 'custom-1',
      name: 'My Exam',
      startTime: ExamTime(hour: 10, minute: 0),
      endTime: ExamTime(hour: 11, minute: 0),
      reminders: [],
    );

    final result = await useCase(custom);
    expect(result, const Right<Failure, Unit>(unit));
    verify(() => repository.deletePreset('custom-1')).called(1);
  });
}
