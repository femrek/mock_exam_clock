import 'package:material_ui/material_ui.dart';

/// Design tokens for the classic ÖSYM-style analog clock face.
@immutable
class ClockThemeColors extends ThemeExtension<ClockThemeColors> {
  const new({
    required this.dialBackground,
    required this.bezelColor,
    required this.bezelBorderColor,
    required this.numeralColor,
    required this.majorTickColor,
    required this.minorTickColor,
    required this.hourHandColor,
    required this.minuteHandColor,
    required this.secondHandColor,
    required this.centerPinColor,
  });

  /// Classic white-dial ÖSYM-inspired colors for light theme.
  static const ClockThemeColors light = ClockThemeColors(
    dialBackground: Color(0xFFFFFFFF),
    bezelColor: Color(0xFFE8ECF0),
    bezelBorderColor: Color(0xFF1F242B),
    numeralColor: Color(0xFF111418),
    majorTickColor: Color(0xFF111418),
    minorTickColor: Color(0xFF4A525D),
    hourHandColor: Color(0xFF111418),
    minuteHandColor: Color(0xFF111418),
    secondHandColor: Color(0xFFC62828),
    centerPinColor: Color(0xFF111418),
  );

  /// High-contrast classic dial colors adapted for dark theme.
  static const ClockThemeColors dark = ClockThemeColors(
    dialBackground: Color(0xFFF6F7F9),
    bezelColor: Color(0xFF2B313B),
    bezelBorderColor: Color(0xFF48515E),
    numeralColor: Color(0xFF111418),
    majorTickColor: Color(0xFF111418),
    minorTickColor: Color(0xFF4A525D),
    hourHandColor: Color(0xFF111418),
    minuteHandColor: Color(0xFF111418),
    secondHandColor: Color(0xFFD32F2F),
    centerPinColor: Color(0xFF111418),
  );

  final Color dialBackground;
  final Color bezelColor;
  final Color bezelBorderColor;
  final Color numeralColor;
  final Color majorTickColor;
  final Color minorTickColor;
  final Color hourHandColor;
  final Color minuteHandColor;
  final Color secondHandColor;
  final Color centerPinColor;

  @override
  ClockThemeColors copyWith({
    Color? dialBackground,
    Color? bezelColor,
    Color? bezelBorderColor,
    Color? numeralColor,
    Color? majorTickColor,
    Color? minorTickColor,
    Color? hourHandColor,
    Color? minuteHandColor,
    Color? secondHandColor,
    Color? centerPinColor,
  }) {
    return ClockThemeColors(
      dialBackground: dialBackground ?? this.dialBackground,
      bezelColor: bezelColor ?? this.bezelColor,
      bezelBorderColor: bezelBorderColor ?? this.bezelBorderColor,
      numeralColor: numeralColor ?? this.numeralColor,
      majorTickColor: majorTickColor ?? this.majorTickColor,
      minorTickColor: minorTickColor ?? this.minorTickColor,
      hourHandColor: hourHandColor ?? this.hourHandColor,
      minuteHandColor: minuteHandColor ?? this.minuteHandColor,
      secondHandColor: secondHandColor ?? this.secondHandColor,
      centerPinColor: centerPinColor ?? this.centerPinColor,
    );
  }

  @override
  ClockThemeColors lerp(ThemeExtension<ClockThemeColors>? other, double t) {
    if (other is! ClockThemeColors) {
      return this;
    }
    return ClockThemeColors(
      dialBackground: Color.lerp(dialBackground, other.dialBackground, t)!,
      bezelColor: Color.lerp(bezelColor, other.bezelColor, t)!,
      bezelBorderColor: Color.lerp(
        bezelBorderColor,
        other.bezelBorderColor,
        t,
      )!,
      numeralColor: Color.lerp(numeralColor, other.numeralColor, t)!,
      majorTickColor: Color.lerp(majorTickColor, other.majorTickColor, t)!,
      minorTickColor: Color.lerp(minorTickColor, other.minorTickColor, t)!,
      hourHandColor: Color.lerp(hourHandColor, other.hourHandColor, t)!,
      minuteHandColor: Color.lerp(minuteHandColor, other.minuteHandColor, t)!,
      secondHandColor: Color.lerp(secondHandColor, other.secondHandColor, t)!,
      centerPinColor: Color.lerp(centerPinColor, other.centerPinColor, t)!,
    );
  }
}

/// Application theme definitions built on Material 3 color schemes.
abstract final class AppTheme {
  static const Color _seedColor = Color(0xFF1E56A0);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
    extensions: const [ClockThemeColors.light],
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
    ),
    extensions: const [ClockThemeColors.dark],
  );
}
