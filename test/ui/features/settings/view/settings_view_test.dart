import 'package:bloc_test/bloc_test.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_cubit.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_state.dart';
import 'package:exam_clock/ui/core/theme/app_theme.dart';
import 'package:exam_clock/ui/features/settings/view/settings_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockSettingsCubit extends MockCubit<SettingsState>
    implements SettingsCubit;

void main() {
  late _MockSettingsCubit cubit;

  setUp(() async {
    await LocaleSettings.setLocale(AppLocale.en);
    cubit = _MockSettingsCubit();
  });

  Widget buildSubject(SettingsState state) {
    whenListen(cubit, Stream<SettingsState>.value(state), initialState: state);

    return TranslationProvider(
      child: MaterialApp(
        theme: AppTheme.light,
        home: BlocProvider<SettingsCubit>.value(
          value: cubit,
          child: const SettingsView(),
        ),
      ),
    );
  }

  testWidgets('hides Do Not Disturb setting when unsupported (iOS)', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildSubject(const SettingsState(isLoading: false)),
    );

    expect(find.text('Keep Screen On'), findsOneWidget);
    expect(find.text('Do Not Disturb During Session'), findsNothing);
  });

  testWidgets('shows Do Not Disturb setting when supported (Android)', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildSubject(const SettingsState(isLoading: false, isDndSupported: true)),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();

    expect(find.text('Do Not Disturb During Session'), findsOneWidget);
  });

  testWidgets('renders and toggles Share Diagnostic Logs setting', (
    tester,
  ) async {
    when(() => cubit.setAllowRemoteLogging(enabled: true))
        .thenAnswer((_) async {});

    await tester.pumpWidget(
      buildSubject(const SettingsState(isLoading: false)),
    );

    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();

    expect(find.text('Share Diagnostic Logs'), findsOneWidget);
    await tester.tap(find.text('Share Diagnostic Logs'));
    await tester.pumpAndSettle();

    verify(() => cubit.setAllowRemoteLogging(enabled: true)).called(1);
  });
}
