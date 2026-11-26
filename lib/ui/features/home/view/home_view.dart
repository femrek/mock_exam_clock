import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:exam_clock/ui/features/home/viewmodel/home_cubit.dart';
import 'package:exam_clock/ui/features/home/viewmodel/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation widget for the Home screen.
class HomeView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(translations.home.title)),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Center(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              return switch (state) {
                HomeInitial() => const CircularProgressIndicator(),
                HomeReady() => Text(
                  translations.home.placeholder,
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                HomeFailure(:final failure) => Text(
                  failure.message,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(color: Theme.of(context).colorScheme.error),
                  textAlign: TextAlign.center,
                ),
              };
            },
          ),
        ),
      ),
    );
  }
}
