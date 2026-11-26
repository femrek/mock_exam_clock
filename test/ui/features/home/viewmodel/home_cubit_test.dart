import 'package:bloc_test/bloc_test.dart';
import 'package:exam_clock/ui/features/home/viewmodel/home_cubit.dart';
import 'package:exam_clock/ui/features/home/viewmodel/home_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HomeCubit', () {
    test('initial state is HomeState.initial', () async {
      final cubit = HomeCubit();
      expect(cubit.state, const HomeState.initial());
      await cubit.close();
    });

    blocTest<HomeCubit, HomeState>(
      'emits [HomeState.ready] when initialize is called',
      build: HomeCubit.new,
      act: (cubit) => cubit.initialize(),
      expect: () => const [HomeState.ready()],
    );
  });
}
