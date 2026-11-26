import 'package:auto_route/auto_route.dart';
import 'package:exam_clock/ui/features/settings/view/settings_view.dart';
import 'package:flutter/widgets.dart';

/// Composition-root wrapper for the Settings screen.
///
/// Consumes the global `SettingsCubit` provided by `AppRoot`.
@RoutePage()
class SettingsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => const SettingsView();
}
