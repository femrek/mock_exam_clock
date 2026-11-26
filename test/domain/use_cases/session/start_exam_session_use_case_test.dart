import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:exam_clock/domain/use_cases/session/start_exam_session_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockSettingsRepository extends Mock implements SettingsRepository;

class _MockDeviceControlRepository extends Mock
    implements DeviceControlRepository;

void main() {
  late _MockSettingsRepository settingsRepository;
  late _MockDeviceControlRepository deviceControlRepository;
  late StartExamSessionUseCase useCase;

  setUp(() {
    settingsRepository = _MockSettingsRepository();
    deviceControlRepository = _MockDeviceControlRepository();
    useCase = StartExamSessionUseCase(
      settingsRepository,
      deviceControlRepository,
    );
  });

  test(
    'enables wakelock and Android DND when configured and permitted',
    () async {
      when(() => settingsRepository.getSettings()).thenAnswer(
        (_) async => const Right(AppSettings(doNotDisturbDuringSession: true)),
      );
      when(() => deviceControlRepository.setKeepScreenOn(enabled: true))
          .thenAnswer((_) async => const Right(unit));
      when(() => deviceControlRepository.isDoNotDisturbSupported())
          .thenAnswer((_) async => const Right(true));
      when(() => deviceControlRepository.hasDoNotDisturbPermission())
          .thenAnswer((_) async => const Right(true));
      when(() => deviceControlRepository.setDoNotDisturb(enabled: true))
          .thenAnswer((_) async => const Right(unit));

      final result = await useCase();
      expect(result.isRight(), isTrue);
      verify(() => deviceControlRepository.setKeepScreenOn(enabled: true))
          .called(1);
      verify(() => deviceControlRepository.setDoNotDisturb(enabled: true))
          .called(1);
    },
  );

  test('does not toggle DND when disabled in settings', () async {
    when(() => settingsRepository.getSettings())
        .thenAnswer((_) async => const Right(AppSettings()));
    when(() => deviceControlRepository.setKeepScreenOn(enabled: true))
        .thenAnswer((_) async => const Right(unit));

    final result = await useCase();
    expect(result.isRight(), isTrue);
    verifyNever(() => deviceControlRepository.setDoNotDisturb(enabled: true));
  });
}
