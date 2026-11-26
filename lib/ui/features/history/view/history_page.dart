import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:exam_clock/ui/features/history/view/history_view.dart';
import 'package:exam_clock/ui/features/history/viewmodel/history_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

/// Composition-root wrapper for the Session History screen.
@RoutePage()
class HistoryPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HistoryCubit>(
      create: (_) {
        final cubit = GetIt.I<HistoryCubit>();
        unawaited(cubit.loadHistory());
        return cubit;
      },
      child: const HistoryView(),
    );
  }
}
