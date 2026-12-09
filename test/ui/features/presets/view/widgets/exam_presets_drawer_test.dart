import 'package:bloc_test/bloc_test.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_reminder.dart';
import 'package:exam_clock/domain/models/exam_time.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_theme.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_cubit.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_state.dart';
import 'package:exam_clock/ui/features/presets/view/widgets/exam_presets_drawer.dart';
import 'package:exam_clock/ui/features/presets/view/widgets/preset_preview_card.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/presets_cubit.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/presets_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockClockCubit extends MockCubit<ClockState> implements ClockCubit;

class _MockPresetsCubit extends MockCubit<PresetsState> implements PresetsCubit;

void main() {
  late _MockClockCubit clockCubit;
  late _MockPresetsCubit presetsCubit;

  const officialPreset = ExamPreset(
    id: 'official_tyt',
    name: 'TYT',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 13, minute: 0),
    reminders: [ExamReminder(id: 'r5', minutesBeforeEnd: 5)],
    isOfficial: true,
  );
  const customPreset = ExamPreset(
    id: 'custom_1',
    name: 'My Mock',
    startTime: ExamTime(hour: 14, minute: 0),
    endTime: ExamTime(hour: 15, minute: 30),
    reminders: [],
  );

  setUpAll(() {
    registerFallbackValue(officialPreset);
  });

  setUp(() async {
    await LocaleSettings.setLocale(AppLocale.en);
    clockCubit = _MockClockCubit();
    presetsCubit = _MockPresetsCubit();

    when(() => clockCubit.selectPreset(any())).thenAnswer((_) async {});
  });

  Widget buildSubject({
    required ClockState clockState,
    required bool hasActiveSession,
  }) {
    when(() => clockCubit.hasActiveSession).thenReturn(hasActiveSession);
    whenListen(
      clockCubit,
      Stream<ClockState>.value(clockState),
      initialState: clockState,
    );
    const presetsState = PresetsState.loaded(
      officialPresets: [officialPreset],
      customPresets: [customPreset],
    );
    whenListen(
      presetsCubit,
      Stream<PresetsState>.value(presetsState),
      initialState: presetsState,
    );

    return TranslationProvider(
      child: MaterialApp(
        theme: AppTheme.light,
        home: MultiBlocProvider(
          providers: [
            BlocProvider<ClockCubit>.value(value: clockCubit),
            BlocProvider<PresetsCubit>.value(value: presetsCubit),
          ],
          child: const Scaffold(body: ExamPresetsDrawer()),
        ),
      ),
    );
  }

  testWidgets(
    'shows preview card, official tag without copy button, and selects '
    'preset immediately when idle',
    (tester) async {
      await tester.pumpWidget(
        buildSubject(
          clockState: ClockState(
            displayTime: DateTime(2026, 6, 15, 10, 15),
            selectedPreset: officialPreset,
          ),
          hasActiveSession: false,
        ),
      );

      expect(find.byType(PresetPreviewCard), findsOneWidget);
      expect(find.text('Predefined'), findsNWidgets(2));
      expect(find.text('10:15'), findsOneWidget);
      expect(find.text('13:00'), findsOneWidget);
      expect(find.byIcon(Icons.copy_outlined), findsNothing);
      expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
      expect(find.byIcon(Icons.delete_outline), findsOneWidget);

      await tester.tap(find.text('My Mock'));
      await tester.pumpAndSettle();

      verify(() => clockCubit.selectPreset(customPreset)).called(1);
      expect(find.byType(ExamPresetsDrawer), findsOneWidget);
    },
  );

  testWidgets(
    'prompts confirmation dialog when switching during active session',
    (tester) async {
      await tester.pumpWidget(
        buildSubject(
          clockState: ClockState(
            displayTime: DateTime(2026, 6, 15, 10, 20),
            selectedPreset: officialPreset,
            sessionStatus: ExamClockSessionStatus.running,
          ),
          hasActiveSession: true,
        ),
      );

      await tester.tap(find.text('My Mock'));
      await tester.pumpAndSettle();

      expect(find.text('Switch Exam Preset?'), findsOneWidget);
      verifyNever(() => clockCubit.selectPreset(any()));

      await tester.tap(find.text('Switch'));
      await tester.pumpAndSettle();

      verify(() => clockCubit.selectPreset(customPreset)).called(1);
    },
  );
}
