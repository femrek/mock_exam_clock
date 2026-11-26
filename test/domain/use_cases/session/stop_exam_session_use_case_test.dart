import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:exam_clock/domain/use_cases/session/stop_exam_session_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockSettingsRepository extends Mock implements SettingsRepository;

class _MockDeviceControlRepository extends Mock
    implements DeviceControlRepository;

void main() {
  late _MockSettingsRepository settingsRepository;
  late _MockDeviceControlRepository deviceControlRepository;
  late StopExamSessionUseCase useCase;

  setUp(() {
    settingsRepository = _MockSettingsRepository();
    deviceControlRepository = _MockDeviceControlRepository();
    useCase = StopExamSessionUseCase(
      settingsRepository,
      deviceControlRepository,
    );
  });

  test('restores DND even if doNotDisturbDuringSession was toggled off '
      'mid-session', () async {
    when(() => deviceControlRepository.isDoNotDisturbSupported())
        .thenAnswer((_) async => const Right(true));
    when(() => deviceControlRepository.hasDoNotDisturbPermission())
        .thenAnswer((_) async => const Right(true));
    when(() => deviceControlRepository.setDoNotDisturb(enabled: false))
        .thenAnswer((_) async => const Right(unit));
    when(() => settingsRepository.getSettings())
        .thenAnswer((_) async => const Right(AppSettings()));
    when(() => deviceControlRepository.setKeepScreenOn(enabled: true))
        .thenAnswer((_) async => const Right(unit));

    final result = await useCase();
    expect(result.isRight(), isTrue);
    verify(() => deviceControlRepository.setDoNotDisturb(enabled: false))
        .called(1);
  });
}
