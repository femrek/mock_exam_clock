import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:exam_clock/ui/features/clock/view/clock_view.dart';
import 'package:exam_clock/ui/features/clock/viewmodel/clock_cubit.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/presets_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

/// Composition-root wrapper for the Clock screen and its Presets drawer.
@RoutePage()
class ClockPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ClockCubit>(
          create: (_) {
            final cubit = GetIt.I<ClockCubit>();
            unawaited(cubit.initialize());
            return cubit;
          },
        ),
        BlocProvider<PresetsCubit>(
          create: (_) {
            final cubit = GetIt.I<PresetsCubit>();
            unawaited(cubit.loadPresets());
            return cubit;
          },
        ),
      ],
      child: const ClockView(),
    );
  }
}
