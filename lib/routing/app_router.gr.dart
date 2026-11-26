// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i5;
import 'package:exam_clock/domain/models/exam_preset.dart' as _i6;
import 'package:exam_clock/ui/features/clock/view/clock_page.dart' as _i1;
import 'package:exam_clock/ui/features/history/view/history_page.dart' as _i2;
import 'package:exam_clock/ui/features/presets/view/preset_editor_page.dart'
    as _i3;
import 'package:exam_clock/ui/features/settings/view/settings_page.dart' as _i4;
import 'package:flutter/widgets.dart' as _i7;

/// generated route for
/// [_i1.ClockPage]
class ClockRoute extends _i5.PageRouteInfo<void> {
  const ClockRoute({List<_i5.PageRouteInfo>? children})
    : super(ClockRoute.name, initialChildren: children);

  static const String name = 'ClockRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i1.ClockPage();
    },
  );
}

/// generated route for
/// [_i2.HistoryPage]
class HistoryRoute extends _i5.PageRouteInfo<void> {
  const HistoryRoute({List<_i5.PageRouteInfo>? children})
    : super(HistoryRoute.name, initialChildren: children);

  static const String name = 'HistoryRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i2.HistoryPage();
    },
  );
}

/// generated route for
/// [_i3.PresetEditorPage]
class PresetEditorRoute extends _i5.PageRouteInfo<PresetEditorRouteArgs> {
  PresetEditorRoute({
    _i6.ExamPreset? initialPreset,
    _i7.Key? key,
    List<_i5.PageRouteInfo>? children,
  }) : super(
         PresetEditorRoute.name,
         args: PresetEditorRouteArgs(initialPreset: initialPreset, key: key),
         initialChildren: children,
       );

  static const String name = 'PresetEditorRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PresetEditorRouteArgs>(
        orElse: () => const PresetEditorRouteArgs(),
      );
      return _i3.PresetEditorPage(
        initialPreset: args.initialPreset,
        key: args.key,
      );
    },
  );
}

class PresetEditorRouteArgs {
  const PresetEditorRouteArgs({this.initialPreset, this.key});

  final _i6.ExamPreset? initialPreset;

  final _i7.Key? key;

  @override
  String toString() {
    return 'PresetEditorRouteArgs{initialPreset: $initialPreset, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PresetEditorRouteArgs) return false;
    return initialPreset == other.initialPreset && key == other.key;
  }

  @override
  int get hashCode => initialPreset.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i4.SettingsPage]
class SettingsRoute extends _i5.PageRouteInfo<void> {
  const SettingsRoute({List<_i5.PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i5.PageInfo page = _i5.PageInfo(
    name,
    builder: (data) {
      return const _i4.SettingsPage();
    },
  );
}
