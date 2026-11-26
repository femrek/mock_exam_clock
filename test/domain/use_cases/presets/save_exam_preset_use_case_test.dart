import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_reminder.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart';
import 'package:exam_clock/domain/use_cases/presets/save_exam_preset_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockExamPresetRepository extends Mock implements ExamPresetRepository;

void main() {
  late _MockExamPresetRepository repository;
  late SaveExamPresetUseCase useCase;

  setUpAll(() {
    registerFallbackValue(
      const ExamPreset(
        id: 'fallback',
        name: 'Fallback',
        startTime: ExamTime(hour: 10, minute: 0),
        endTime: ExamTime(hour: 11, minute: 0),
        reminders: [],
      ),
    );
  });

  setUp(() {
    repository = _MockExamPresetRepository();
    useCase = SaveExamPresetUseCase(repository);
  });

  test('rejects official preset modification', () async {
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
    verifyNever(() => repository.savePreset(any()));
  });

  test('rejects empty name and invalid time range', () async {
    const emptyName = ExamPreset(
      id: '1',
      name: '   ',
      startTime: ExamTime(hour: 10, minute: 0),
      endTime: ExamTime(hour: 11, minute: 0),
      reminders: [],
    );
    final emptyResult = await useCase(emptyName);
    expect(emptyResult.isLeft(), isTrue);

    const badTime = ExamPreset(
      id: '2',
      name: 'Mock',
      startTime: ExamTime(hour: 12, minute: 0),
      endTime: ExamTime(hour: 11, minute: 0),
      reminders: [],
    );
    final badTimeResult = await useCase(badTime);
    expect(badTimeResult.isLeft(), isTrue);
  });

  test('rejects reminder outside exam duration', () async {
    const invalidReminder = ExamPreset(
      id: '3',
      name: 'Short Mock',
      startTime: ExamTime(hour: 10, minute: 0),
      endTime: ExamTime(hour: 10, minute: 30),
      reminders: [ExamReminder(id: 'r1', minutesBeforeEnd: 30)],
    );

    final result = await useCase(invalidReminder);
    expect(result.isLeft(), isTrue);
    verifyNever(() => repository.savePreset(any()));
  });

  test('saves valid preset with trimmed name', () async {
    when(() => repository.savePreset(any()))
        .thenAnswer((_) async => const Right(unit));

    const valid = ExamPreset(
      id: '4',
      name: '  TYT Practice  ',
      startTime: ExamTime(hour: 10, minute: 15),
      endTime: ExamTime(hour: 13, minute: 0),
      reminders: [ExamReminder(id: 'r1', minutesBeforeEnd: 5)],
    );

    final result = await useCase(valid);
    expect(result, const Right<Failure, Unit>(unit));
    verify(() => repository.savePreset(valid.copyWith(name: 'TYT Practice')))
        .called(1);
  });
}
