import 'package:exam_clock/domain/models/active_exam_session.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_reminder.dart';
import 'package:exam_clock/domain/models/exam_session_record.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:exam_clock/domain/use_cases/history/record_exam_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/presets/get_exam_presets_use_case.dart';
import 'package:exam_clock/domain/use_cases/presets/get_selected_preset_id_use_case.dart';
import 'package:exam_clock/domain/use_cases/presets/save_selected_preset_id_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/clear_active_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/get_active_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/save_active_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/start_exam_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/stop_exam_session_use_case.dart';
import 'package:exam_clock/domain/use_cases/session/trigger_exam_alert_use_case.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_cubit.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetExamPresetsUseCase extends Mock implements GetExamPresetsUseCase;

class _MockGetSelectedPresetIdUseCase extends Mock
    implements GetSelectedPresetIdUseCase;

class _MockSaveSelectedPresetIdUseCase extends Mock
    implements SaveSelectedPresetIdUseCase;

class _MockGetActiveSessionUseCase extends Mock
    implements GetActiveSessionUseCase;

class _MockSaveActiveSessionUseCase extends Mock
    implements SaveActiveSessionUseCase;

class _MockClearActiveSessionUseCase extends Mock
    implements ClearActiveSessionUseCase;

class _MockStartExamSessionUseCase extends Mock
    implements StartExamSessionUseCase;

class _MockStopExamSessionUseCase extends Mock
    implements StopExamSessionUseCase;

class _MockTriggerExamAlertUseCase extends Mock
    implements TriggerExamAlertUseCase;

class _MockRecordExamSessionUseCase extends Mock
    implements RecordExamSessionUseCase;

void main() {
  late _MockGetExamPresetsUseCase getPresetsUseCase;
  late _MockGetSelectedPresetIdUseCase getSelectedIdUseCase;
  late _MockSaveSelectedPresetIdUseCase saveSelectedIdUseCase;
  late _MockGetActiveSessionUseCase getActiveSessionUseCase;
  late _MockSaveActiveSessionUseCase saveActiveSessionUseCase;
  late _MockClearActiveSessionUseCase clearActiveSessionUseCase;
  late _MockStartExamSessionUseCase startUseCase;
  late _MockStopExamSessionUseCase stopUseCase;
  late _MockTriggerExamAlertUseCase triggerAlertUseCase;
  late _MockRecordExamSessionUseCase recordSessionUseCase;
  late DateTime fakeNow;

  const firstPreset = ExamPreset(
    id: 'official_tyt',
    name: 'TYT',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 13, minute: 0),
    reminders: [],
    isOfficial: true,
  );

  const testPreset = ExamPreset(
    id: 'test-preset',
    name: 'Mini Exam',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 10, minute: 25),
    reminders: [ExamReminder(id: 'r5', minutesBeforeEnd: 5)],
  );

  setUpAll(() {
    registerFallbackValue(
      ActiveExamSession(
        presetId: 'fallback',
        isPaused: false,
        sessionStartedAt: DateTime(2026),
        accumulatedSeconds: 0,
        triggeredReminderIds: const [],
      ),
    );
    registerFallbackValue(
      ExamSessionRecord(
        presetId: 'fallback',
        presetName: 'Fallback',
        plannedStartTime: const ExamTime(hour: 10, minute: 0),
        plannedEndTime: const ExamTime(hour: 10, minute: 10),
        startedAt: DateTime(2026),
        endedAt: DateTime(2026),
        actualElapsed: Duration.zero,
        status: ExamSessionStatus.completed,
      ),
    );
  });

  setUp(() {
    getPresetsUseCase = _MockGetExamPresetsUseCase();
    getSelectedIdUseCase = _MockGetSelectedPresetIdUseCase();
    saveSelectedIdUseCase = _MockSaveSelectedPresetIdUseCase();
    getActiveSessionUseCase = _MockGetActiveSessionUseCase();
    saveActiveSessionUseCase = _MockSaveActiveSessionUseCase();
    clearActiveSessionUseCase = _MockClearActiveSessionUseCase();
    startUseCase = _MockStartExamSessionUseCase();
    stopUseCase = _MockStopExamSessionUseCase();
    triggerAlertUseCase = _MockTriggerExamAlertUseCase();
    recordSessionUseCase = _MockRecordExamSessionUseCase();
    fakeNow = DateTime(2026, 6, 15, 20);

    when(() => getPresetsUseCase())
        .thenAnswer((_) async => const Right([firstPreset, testPreset]));
    when(() => getSelectedIdUseCase())
        .thenAnswer((_) async => const Right(null));
    when(() => saveSelectedIdUseCase(any()))
        .thenAnswer((_) async => const Right(unit));
    when(() => getActiveSessionUseCase())
        .thenAnswer((_) async => const Right(null));
    when(() => saveActiveSessionUseCase(any()))
        .thenAnswer((_) async => const Right(unit));
    when(() => clearActiveSessionUseCase())
        .thenAnswer((_) async => const Right(unit));
    when(() => startUseCase()).thenAnswer((_) async => const Right(unit));
    when(() => stopUseCase()).thenAnswer((_) async => const Right(unit));
    when(() => triggerAlertUseCase(overrideMode: any(named: 'overrideMode')))
        .thenAnswer((_) async => const Right(unit));
    when(() => recordSessionUseCase(any())).thenAnswer(
      (invocation) async => Right(
        (invocation.positionalArguments.first as ExamSessionRecord).copyWith(
          id: 1,
        ),
      ),
    );
  });

  ClockCubit buildCubit() => ClockCubit.withClock(
    getPresetsUseCase,
    getSelectedIdUseCase,
    saveSelectedIdUseCase,
    getActiveSessionUseCase,
    saveActiveSessionUseCase,
    clearActiveSessionUseCase,
    startUseCase,
    stopUseCase,
    triggerAlertUseCase,
    recordSessionUseCase,
    clockNow: () => fakeNow,
  );

  test(
    'initialize selects first preset by default when none is persisted',
    () async {
      final cubit = buildCubit();
      addTearDown(cubit.close);

      await cubit.initialize();
      expect(cubit.state.selectedPreset, firstPreset);
      verify(() => saveSelectedIdUseCase(firstPreset.id)).called(1);
    },
  );

  test(
    'initialize restores persisted running session with elapsed time',
    () async {
      final startedAt = DateTime(2026, 6, 15, 19, 57);
      when(() => getActiveSessionUseCase()).thenAnswer(
        (_) async => Right(
          ActiveExamSession(
            presetId: 'test-preset',
            isPaused: false,
            sessionStartedAt: startedAt,
            runningSince: startedAt,
            accumulatedSeconds: 0,
            triggeredReminderIds: const [],
          ),
        ),
      );

      final cubit = buildCubit();
      addTearDown(cubit.close);

      await cubit.initialize();
      expect(cubit.state.selectedPreset, testPreset);
      expect(cubit.state.sessionStatus, ExamClockSessionStatus.running);
      expect(cubit.state.elapsedSeconds, 180);
      expect(cubit.state.displayTime.hour, 10);
      expect(cubit.state.displayTime.minute, 18);
      verify(() => startUseCase()).called(1);
    },
  );

  test(
    'initialize restores persisted paused session without advancing time',
    () async {
      when(() => getActiveSessionUseCase()).thenAnswer(
        (_) async => Right(
          ActiveExamSession(
            presetId: 'test-preset',
            isPaused: true,
            sessionStartedAt: DateTime(2026, 6, 15, 18),
            accumulatedSeconds: 240,
            triggeredReminderIds: const [],
          ),
        ),
      );

      final cubit = buildCubit();
      addTearDown(cubit.close);

      await cubit.initialize();
      expect(cubit.state.sessionStatus, ExamClockSessionStatus.paused);
      expect(cubit.state.elapsedSeconds, 240);
      expect(cubit.state.displayTime.hour, 10);
      expect(cubit.state.displayTime.minute, 19);
    },
  );

  test(
    'initialize auto-completes session that finished while app was closed',
    () async {
      final startedAt = DateTime(2026, 6, 15, 19, 30);
      when(() => getActiveSessionUseCase()).thenAnswer(
        (_) async => Right(
          ActiveExamSession(
            presetId: 'test-preset',
            isPaused: false,
            sessionStartedAt: startedAt,
            runningSince: startedAt,
            accumulatedSeconds: 0,
            triggeredReminderIds: const [],
          ),
        ),
      );

      final cubit = buildCubit();
      addTearDown(cubit.close);

      await cubit.initialize();
      expect(cubit.state.sessionStatus, ExamClockSessionStatus.completed);
      expect(cubit.state.displayTime.hour, 10);
      expect(cubit.state.displayTime.minute, 25);
      verify(() => clearActiveSessionUseCase()).called(1);
      verify(
        () => recordSessionUseCase(
          any(
            that: isA<ExamSessionRecord>().having(
              (r) => r.status,
              'status',
              ExamSessionStatus.completed,
            ),
          ),
        ),
      ).called(1);
    },
  );

  test('starts at simulated preset startTime, fires reminder, '
      'and records completion', () async {
    final cubit = buildCubit();
    addTearDown(cubit.close);

    await cubit.selectPreset(testPreset);
    expect(cubit.state.displayTime.hour, 10);
    expect(cubit.state.displayTime.minute, 15);
    verify(() => saveSelectedIdUseCase(testPreset.id)).called(1);

    await cubit.startSession();
    expect(cubit.state.sessionStatus, ExamClockSessionStatus.running);
    verify(() => saveActiveSessionUseCase(any())).called(1);

    fakeNow = fakeNow.add(const Duration(minutes: 5));
    cubit.tick();
    expect(cubit.state.displayTime.hour, 10);
    expect(cubit.state.displayTime.minute, 20);
    expect(cubit.state.triggeredReminderIds, contains('r5'));
    expect(cubit.state.activeBanner, isA<ClockReminderBanner>());
    verify(() => triggerAlertUseCase()).called(1);

    fakeNow = fakeNow.add(const Duration(minutes: 5));
    cubit.tick();
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.sessionStatus, ExamClockSessionStatus.completed);
    expect(cubit.state.displayTime.hour, 10);
    expect(cubit.state.displayTime.minute, 25);
    verify(() => clearActiveSessionUseCase()).called(1);
    verify(() => stopUseCase()).called(1);
    verify(
      () => recordSessionUseCase(
        any(
          that: isA<ExamSessionRecord>().having(
            (r) => r.status,
            'status',
            ExamSessionStatus.completed,
          ),
        ),
      ),
    ).called(1);
  });

  test(
    'close does not stop device controls when a session is active',
    () async {
      final cubit = buildCubit();

      await cubit.selectPreset(testPreset);
      await cubit.startSession();
      await cubit.close();

      verifyNever(() => stopUseCase());
    },
  );
}
