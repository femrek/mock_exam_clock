import 'dart:math' as math;

import 'package:exam_clock/core/utils/exam_time_formatter.dart';
import 'package:exam_clock/i18n/strings.g.dart';
import 'package:exam_clock/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Classic ÖSYM-style round analog wall clock with zero logos or icons.
///
/// Renders a crisp white dial, bold Arabic numerals (1–12), 60 minute/hour
/// tick marks, and classic hour, minute, and second hands.
class OsymAnalogClock extends StatelessWidget {
  const new({required this.time, super.key});

  /// The time currently displayed by the clock hands.
  final DateTime time;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<ClockThemeColors>() ??
        ClockThemeColors.light;
    final translations = Translations.of(context);
    final formattedTime = ExamTimeFormatter.formatHourMinute(
      time.hour,
      time.minute,
    );

    return Semantics(
      label: translations.clock.clockSemanticLabel(time: formattedTime),
      child: AspectRatio(
        aspectRatio: 1,
        child: CustomPaint(
          painter: _OsymClockPainter(time: time, colors: colors),
        ),
      ),
    );
  }
}

class _OsymClockPainter extends CustomPainter {
  const new({required this.time, required this.colors});

  final DateTime time;
  final ClockThemeColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    if (radius <= 0) {
      return;
    }

    _drawDialAndBezel(canvas, center, radius);
    _drawTickMarks(canvas, center, radius);
    _drawNumerals(canvas, center, radius);
    _drawHands(canvas, center, radius);
    _drawCenterPin(canvas, center, radius);
  }

  void _drawDialAndBezel(Canvas canvas, Offset center, double radius) {
    final bezelPaint = Paint()
      ..color = colors.bezelColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, bezelPaint);

    final dialRadius = radius * 0.94;
    final dialPaint = Paint()
      ..color = colors.dialBackground
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, dialRadius, dialPaint);

    final outerBorderPaint = Paint()
      ..color = colors.bezelBorderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.022;
    canvas.drawCircle(
      center,
      radius - outerBorderPaint.strokeWidth / 2,
      outerBorderPaint,
    );

    final innerBorderPaint = Paint()
      ..color = colors.bezelBorderColor.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.008;
    canvas.drawCircle(center, dialRadius, innerBorderPaint);
  }

  void _drawTickMarks(Canvas canvas, Offset center, double radius) {
    final innerTickRadius = radius * 0.82;
    final outerTickRadius = radius * 0.905;

    final guideCirclePaint = Paint()
      ..color = colors.minorTickColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.006;
    canvas.drawCircle(center, innerTickRadius, guideCirclePaint);

    final majorPaint = Paint()
      ..color = colors.majorTickColor
      ..strokeWidth = radius * 0.025
      ..strokeCap = StrokeCap.butt;
    final minorPaint = Paint()
      ..color = colors.minorTickColor
      ..strokeWidth = radius * 0.008
      ..strokeCap = StrokeCap.butt;

    for (var i = 0; i < 60; i++) {
      final isMajor = i % 5 == 0;
      final angle = (i * 6 - 90) * math.pi / 180;

      final start = Offset(
        center.dx + math.cos(angle) * innerTickRadius,
        center.dy + math.sin(angle) * innerTickRadius,
      );
      final end = Offset(
        center.dx + math.cos(angle) * outerTickRadius,
        center.dy + math.sin(angle) * outerTickRadius,
      );
      canvas.drawLine(start, end, isMajor ? majorPaint : minorPaint);
    }
  }

  void _drawNumerals(Canvas canvas, Offset center, double radius) {
    final numeralRadius = radius * 0.66;
    final fontSize = radius * 0.19;
    final textStyle = TextStyle(
      color: colors.numeralColor,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      height: 1,
    );

    for (var hour = 1; hour <= 12; hour++) {
      final angle = (hour * 30 - 90) * math.pi / 180;
      final painter = TextPainter(
        text: TextSpan(text: '$hour', style: textStyle),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout();

      final offset = Offset(
        center.dx + math.cos(angle) * numeralRadius - painter.width / 2,
        center.dy + math.sin(angle) * numeralRadius - painter.height / 2,
      );
      painter.paint(canvas, offset);
    }
  }

  void _drawHands(Canvas canvas, Offset center, double radius) {
    final second = time.second.toDouble();
    final minute = time.minute + second / 60;
    final hour = (time.hour % 12) + minute / 60;

    final hourAngle = (hour * 30 - 90) * math.pi / 180;
    final minuteAngle = (minute * 6 - 90) * math.pi / 180;
    final secondAngle = (second * 6 - 90) * math.pi / 180;

    _drawTaperedHand(
      canvas: canvas,
      center: center,
      angle: hourAngle,
      length: radius * 0.48,
      tailLength: radius * 0.11,
      baseWidth: radius * 0.044,
      tipWidth: radius * 0.022,
      color: colors.hourHandColor,
    );

    _drawTaperedHand(
      canvas: canvas,
      center: center,
      angle: minuteAngle,
      length: radius * 0.72,
      tailLength: radius * 0.14,
      baseWidth: radius * 0.032,
      tipWidth: radius * 0.014,
      color: colors.minuteHandColor,
    );

    final secondPaint = Paint()
      ..color = colors.secondHandColor
      ..strokeWidth = radius * 0.011
      ..strokeCap = StrokeCap.round;

    final secondTip = Offset(
      center.dx + math.cos(secondAngle) * (radius * 0.78),
      center.dy + math.sin(secondAngle) * (radius * 0.78),
    );
    final secondTail = Offset(
      center.dx - math.cos(secondAngle) * (radius * 0.18),
      center.dy - math.sin(secondAngle) * (radius * 0.18),
    );
    canvas.drawLine(secondTail, secondTip, secondPaint);
  }

  void _drawTaperedHand({
    required Canvas canvas,
    required Offset center,
    required double angle,
    required double length,
    required double tailLength,
    required double baseWidth,
    required double tipWidth,
    required Color color,
  }) {
    final cosA = math.cos(angle);
    final sinA = math.sin(angle);
    final perpX = -sinA;
    final perpY = cosA;

    final halfBase = baseWidth / 2;
    final halfTip = tipWidth / 2;

    final tailX = center.dx - cosA * tailLength;
    final tailY = center.dy - sinA * tailLength;
    final tipX = center.dx + cosA * length;
    final tipY = center.dy + sinA * length;

    final path = Path()
      ..moveTo(tailX + perpX * halfBase, tailY + perpY * halfBase)
      ..lineTo(tipX + perpX * halfTip, tipY + perpY * halfTip)
      ..lineTo(tipX - perpX * halfTip, tipY - perpY * halfTip)
      ..lineTo(tailX - perpX * halfBase, tailY - perpY * halfBase)
      ..close();

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, paint);
  }

  void _drawCenterPin(Canvas canvas, Offset center, double radius) {
    final outerPin = Paint()
      ..color = colors.centerPinColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius * 0.036, outerPin);

    final innerPin = Paint()
      ..color = colors.secondHandColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius * 0.016, innerPin);
  }

  @override
  bool shouldRepaint(covariant _OsymClockPainter oldDelegate) {
    return oldDelegate.time.hour != time.hour ||
        oldDelegate.time.minute != time.minute ||
        oldDelegate.time.second != time.second ||
        oldDelegate.colors != colors;
  }
}
