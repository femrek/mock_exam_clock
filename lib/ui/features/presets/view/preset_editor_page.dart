import 'package:auto_route/auto_route.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/ui/features/presets/view/preset_editor_view.dart';
import 'package:exam_clock/ui/features/presets/viewmodel/preset_editor_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

/// Composition-root wrapper for creating or editing a custom exam preset.
@RoutePage()
class PresetEditorPage extends StatelessWidget {
  const new({this.initialPreset, super.key});

  final ExamPreset? initialPreset;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PresetEditorCubit>(
      create: (_) => GetIt.I<PresetEditorCubit>()..initialize(initialPreset),
      child: const PresetEditorView(),
    );
  }
}
