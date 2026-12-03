import 'dart:async';

import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_cubit.dart';
import 'package:exam_clock/ui/core/bloc/settings/settings_state.dart';
import 'package:exam_clock/ui/core/theme/app_spacing.dart';
import 'package:exam_clock/ui/core/utils/failure_message_mapper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation widget for managing sound/vibration, theme, keep-screen-on,
/// language, and Android-only Do Not Disturb settings.
class SettingsView extends StatefulWidget {
  const new({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  AppLifecycleListener? _lifecycleListener;
  bool _awaitingDndPermissionReturn = false;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: () {
        if (_awaitingDndPermissionReturn && mounted) {
          _awaitingDndPermissionReturn = false;
          unawaited(
            context.read<SettingsCubit>().refreshDndStatus(
              enableIfGranted: true,
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _lifecycleListener?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return BlocListener<SettingsCubit, SettingsState>(
      listenWhen: (previous, current) =>
          (previous.failure != current.failure && current.failure != null) ||
          (!previous.showDndPermissionPrompt &&
              current.showDndPermissionPrompt),
      listener: (context, state) {
        if (state.showDndPermissionPrompt) {
          unawaited(_showDndPermissionDialog(context));
          return;
        }
        final failure = state.failure;
        if (failure != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(FailureMessageMapper.map(failure, translations)),
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(translations.settings.title)),
        body: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            final cubit = context.read<SettingsCubit>();
            final settings = state.settings;

            return ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                _SectionHeader(title: translations.settings.alertsSection),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  translations.settings.alertModeTitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                SegmentedButton<AlertFeedbackMode>(
                  segments: [
                    ButtonSegment(
                      value: AlertFeedbackMode.sound,
                      label: Text(translations.settings.alertSound),
                    ),
                    ButtonSegment(
                      value: AlertFeedbackMode.vibration,
                      label: Text(translations.settings.alertVibration),
                    ),
                    ButtonSegment(
                      value: AlertFeedbackMode.both,
                      label: Text(translations.settings.alertBoth),
                    ),
                    ButtonSegment(
                      value: AlertFeedbackMode.silent,
                      label: Text(translations.settings.alertSilent),
                    ),
                  ],
                  selected: {settings.alertFeedbackMode},
                  onSelectionChanged: (selection) =>
                      unawaited(cubit.setAlertFeedbackMode(selection.first)),
                ),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () => unawaited(cubit.testAlert()),
                    icon: const Icon(Icons.notifications_active_outlined),
                    label: Text(translations.settings.testAlert),
                  ),
                ),
                const Divider(height: AppSpacing.xl),
                _SectionHeader(title: translations.settings.displaySection),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  translations.settings.themeTitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                SegmentedButton<AppThemePreference>(
                  segments: [
                    ButtonSegment(
                      value: AppThemePreference.system,
                      label: Text(translations.settings.themeSystem),
                    ),
                    ButtonSegment(
                      value: AppThemePreference.light,
                      label: Text(translations.settings.themeLight),
                    ),
                    ButtonSegment(
                      value: AppThemePreference.dark,
                      label: Text(translations.settings.themeDark),
                    ),
                  ],
                  selected: {settings.themePreference},
                  onSelectionChanged: (selection) =>
                      unawaited(cubit.setThemePreference(selection.first)),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  translations.settings.languageTitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                SegmentedButton<AppLanguagePreference>(
                  segments: [
                    ButtonSegment(
                      value: AppLanguagePreference.system,
                      label: Text(translations.settings.languageSystem),
                    ),
                    ButtonSegment(
                      value: AppLanguagePreference.en,
                      label: Text(translations.settings.languageEn),
                    ),
                    ButtonSegment(
                      value: AppLanguagePreference.tr,
                      label: Text(translations.settings.languageTr),
                    ),
                  ],
                  selected: {settings.languagePreference},
                  onSelectionChanged: (selection) =>
                      unawaited(cubit.setLanguagePreference(selection.first)),
                ),
                const SizedBox(height: AppSpacing.sm),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(translations.settings.keepScreenOnTitle),
                  subtitle: Text(translations.settings.keepScreenOnSubtitle),
                  value: settings.keepScreenOn,
                  onChanged: (enabled) =>
                      unawaited(cubit.setKeepScreenOn(enabled: enabled)),
                ),
                if (state.isDndSupported) ...[
                  const Divider(height: AppSpacing.xl),
                  _SectionHeader(title: translations.settings.focusSection),
                  const SizedBox(height: AppSpacing.xs),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(translations.settings.dndTitle),
                    subtitle: Text(translations.settings.dndSubtitle),
                    value: settings.doNotDisturbDuringSession,
                    onChanged: (enabled) => unawaited(
                      cubit.setDoNotDisturbDuringSession(enabled: enabled),
                    ),
                  ),
                ],
                const Divider(height: AppSpacing.xl),
                _SectionHeader(title: translations.settings.privacySection),
                const SizedBox(height: AppSpacing.xs),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(translations.settings.shareDiagnosticsTitle),
                  subtitle: Text(
                    translations.settings.shareDiagnosticsSubtitle,
                  ),
                  value: settings.allowRemoteLogging,
                  onChanged: (enabled) => unawaited(
                    cubit.setAllowRemoteLogging(enabled: enabled),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _showDndPermissionDialog(BuildContext context) async {
    final translations = Translations.of(context);
    final cubit = context.read<SettingsCubit>()..clearDndPermissionPrompt();

    final openSettings = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(translations.settings.dndPermissionTitle),
        content: Text(translations.settings.dndPermissionMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(translations.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(translations.settings.dndOpenSettings),
          ),
        ],
      ),
    );

    if (!context.mounted || openSettings != true) {
      return;
    }
    _awaitingDndPermissionReturn = true;
    await cubit.requestDndPermission();
  }
}

class _SectionHeader extends StatelessWidget {
  const new({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: Theme.of(context).colorScheme.primary,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
