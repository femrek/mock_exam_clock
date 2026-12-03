import 'package:bloc_test/bloc_test.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/domain/use_cases/session/get_dnd_status_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/request_dnd_permission_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/trigger_exam_alert_use_case.dart';
import 'package:exam_clock/domain/use_cases/settings/get_settings_use_case.dart';
import 'package:exam_clock/domain/use_cases/settings/update_settings_use_case.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_cubit.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetSettingsUseCase extends Mock implements GetSettingsUseCase;

class _MockUpdateSettingsUseCase extends Mock implements UpdateSettingsUseCase;

class _MockGetDndStatusUseCase extends Mock implements GetDndStatusUseCase;

class _MockRequestDndPermissionUseCase extends Mock
    implements RequestDndPermissionUseCase;

class _MockTriggerExamAlertUseCase extends Mock
    implements TriggerExamAlertUseCase;

void main() {
  late _MockGetSettingsUseCase getSettings;
  late _MockUpdateSettingsUseCase updateSettings;
  late _MockGetDndStatusUseCase getDndStatus;
  late _MockRequestDndPermissionUseCase requestDndPermission;
  late _MockTriggerExamAlertUseCase triggerExamAlert;

  setUpAll(() {
    registerFallbackValue(const AppSettings());
  });

  setUp(() {
    getSettings = _MockGetSettingsUseCase();
    updateSettings = _MockUpdateSettingsUseCase();
    getDndStatus = _MockGetDndStatusUseCase();
    requestDndPermission = _MockRequestDndPermissionUseCase();
    triggerExamAlert = _MockTriggerExamAlertUseCase();
  });

  SettingsCubit buildCubit() => SettingsCubit(
    getSettings,
    updateSettings,
    getDndStatus,
    requestDndPermission,
    triggerExamAlert,
  );

  blocTest<SettingsCubit, SettingsState>(
    'prompts for Android DND permission when enabling without permission',
    build: () {
      when(() => getDndStatus()).thenAnswer(
        (_) async => const Right((isSupported: true, hasPermission: false)),
      );
      return buildCubit();
    },
    seed: () => const SettingsState(isLoading: false, isDndSupported: true),
    act: (cubit) => cubit.setDoNotDisturbDuringSession(enabled: true),
    expect: () => [
      const SettingsState(
        isLoading: false,
        isDndSupported: true,
        showDndPermissionPrompt: true,
      ),
    ],
    verify: (_) {
      verifyNever(() => updateSettings(any()));
    },
  );

  blocTest<SettingsCubit, SettingsState>(
    'updates keepScreenOn preference and persists it',
    build: () {
      when(() => updateSettings(any()))
          .thenAnswer((_) async => const Right(unit));
      return buildCubit();
    },
    seed: () => const SettingsState(isLoading: false),
    act: (cubit) => cubit.setKeepScreenOn(enabled: false),
    expect: () => [
      const SettingsState(
        isLoading: false,
        settings: AppSettings(keepScreenOn: false),
      ),
    ],
    verify: (_) {
      verify(() => updateSettings(const AppSettings(keepScreenOn: false)))
          .called(1);
    },
  );

  blocTest<SettingsCubit, SettingsState>(
    'updates allowRemoteLogging preference and persists it',
    build: () {
      when(() => updateSettings(any()))
          .thenAnswer((_) async => const Right(unit));
      return buildCubit();
    },
    seed: () => const SettingsState(isLoading: false),
    act: (cubit) => cubit.setAllowRemoteLogging(enabled: true),
    expect: () => [
      const SettingsState(
        isLoading: false,
        settings: AppSettings(allowRemoteLogging: true),
      ),
    ],
    verify: (_) {
      verify(
        () => updateSettings(const AppSettings(allowRemoteLogging: true)),
      ).called(1);
    },
  );
}
