import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/repositories/device_control_repository.dart';
import 'package:exam_clock/domain/repositories/logging_repository.dart';
import 'package:exam_clock/domain/repositories/settings_repository.dart';
import 'package:exam_clock/domain/use_cases/settings/update_settings_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockSettingsRepository extends Mock implements SettingsRepository;

class _MockDeviceControlRepository extends Mock
    implements DeviceControlRepository;

class _MockLoggingRepository extends Mock implements LoggingRepository;

void main() {
  late _MockSettingsRepository settingsRepository;
  late _MockDeviceControlRepository deviceControlRepository;
  late _MockLoggingRepository loggingRepository;
  late UpdateSettingsUseCase useCase;

  setUpAll(() {
    registerFallbackValue(const AppSettings());
  });

  setUp(() {
    settingsRepository = _MockSettingsRepository();
    deviceControlRepository = _MockDeviceControlRepository();
    loggingRepository = _MockLoggingRepository();
    useCase = UpdateSettingsUseCase(
      settingsRepository,
      deviceControlRepository,
      loggingRepository,
    );
  });

  test(
    'persists settings, applies keepScreenOn, restores DND, and updates '
    'logging',
    () async {
      const updated = AppSettings(
        keepScreenOn: false,
        themePreference: AppThemePreference.dark,
        allowRemoteLogging: true,
      );
      when(() => settingsRepository.saveSettings(updated))
          .thenAnswer((_) async => const Right(unit));
      when(() => deviceControlRepository.setKeepScreenOn(enabled: false))
          .thenAnswer((_) async => const Right(unit));
      when(() => deviceControlRepository.isDoNotDisturbSupported())
          .thenAnswer((_) async => const Right(true));
      when(() => deviceControlRepository.hasDoNotDisturbPermission())
          .thenAnswer((_) async => const Right(true));
      when(() => deviceControlRepository.setDoNotDisturb(enabled: false))
          .thenAnswer((_) async => const Right(unit));
      when(() => loggingRepository.setRemoteLoggingEnabled(
            allowRemoteLogging: true,
          )).thenAnswer((_) async => const Right(unit));

      final result = await useCase(updated);
      expect(result, const Right<Failure, Unit>(unit));
      verify(() => settingsRepository.saveSettings(updated)).called(1);
      verify(() => deviceControlRepository.setKeepScreenOn(enabled: false))
          .called(1);
      verify(() => deviceControlRepository.setDoNotDisturb(enabled: false))
          .called(1);
      verify(
        () => loggingRepository.setRemoteLoggingEnabled(
          allowRemoteLogging: true,
        ),
      ).called(1);
    },
  );
}
