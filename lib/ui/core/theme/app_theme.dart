import 'package:material_ui/material_ui.dart';

/// Application theme definitions built on Material 3 color schemes.
abstract final class AppTheme {
  static const Color _seedColor = Color(0xFF1E56A0);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
    ),
  );
}
