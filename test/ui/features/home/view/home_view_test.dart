import 'package:bloc_test/bloc_test.dart';
import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/features/home/view/home_view.dart';
import 'package:exam_clock/ui/features/home/viewmodel/home_cubit.dart';
import 'package:exam_clock/ui/features/home/viewmodel/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MockHomeCubit extends MockCubit<HomeState> implements HomeCubit;

void main() {
  late HomeCubit cubit;

  setUp(() {
    LocaleSettings.setLocaleRawSync('en');
    cubit = _MockHomeCubit();
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: BlocProvider<HomeCubit>.value(
          value: cubit,
          child: const HomeView(),
        ),
      ),
    );
  }

  group('HomeView', () {
    testWidgets('renders progress indicator on HomeInitial', (tester) async {
      whenListen(
        cubit,
        const Stream<HomeState>.empty(),
        initialState: const HomeState.initial(),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('renders placeholder copy on HomeReady', (tester) async {
      whenListen(
        cubit,
        const Stream<HomeState>.empty(),
        initialState: const HomeState.ready(),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text(t.home.title), findsOneWidget);
      expect(find.text(t.home.placeholder), findsOneWidget);
    });

    testWidgets('renders failure message on HomeFailure', (tester) async {
      const failure = UnknownFailure('Something went wrong');
      whenListen(
        cubit,
        const Stream<HomeState>.empty(),
        initialState: const HomeState.failure(failure),
      );

      await tester.pumpWidget(buildSubject());

      expect(find.text('Something went wrong'), findsOneWidget);
    });
  });
}
