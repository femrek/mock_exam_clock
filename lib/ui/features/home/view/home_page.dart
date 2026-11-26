import 'package:auto_route/auto_route.dart';
import 'package:exam_clock/ui/features/home/view/home_view.dart';
import 'package:exam_clock/ui/features/home/viewmodel/home_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

/// Composition-root wrapper for the Home screen.
@RoutePage()
class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<HomeCubit>()..initialize(),
      child: const HomeView(),
    );
  }
}
