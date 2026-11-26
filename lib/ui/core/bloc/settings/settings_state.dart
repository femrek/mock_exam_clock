import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/app_settings.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_state.freezed.dart';

/// Immutable global settings state consumed by `AppRoot` and `SettingsView`.
@freezed
abstract class SettingsState with _$SettingsState {
  const factory({
    @Default(AppSettings()) AppSettings settings,
    @Default(true) bool isLoading,
    @Default(false) bool isDndSupported,
    @Default(false) bool hasDndPermission,
    @Default(false) bool showDndPermissionPrompt,
    Failure? failure,
  }) = _SettingsState;
}
