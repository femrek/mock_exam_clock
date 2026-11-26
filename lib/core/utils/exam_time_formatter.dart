/// Pure-Dart formatting and calculation utilities for exam times and durations.
abstract final class ExamTimeFormatter {
  /// Formats [hour] and [minute] as a 24-hour `HH:MM` string.
  static String formatHourMinute(int hour, int minute) {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  /// Formats a [DateTime] as `YYYY-MM-DD HH:MM`.
  static String formatDateTime(DateTime dateTime) {
    final y = dateTime.year.toString().padLeft(4, '0');
    final mo = dateTime.month.toString().padLeft(2, '0');
    final d = dateTime.day.toString().padLeft(2, '0');
    final h = dateTime.hour.toString().padLeft(2, '0');
    final m = dateTime.minute.toString().padLeft(2, '0');
    return '$y-$mo-$d $h:$m';
  }

  /// Formats [duration] as `HH:MM:SS` (or `MM:SS` when under an hour).
  static String formatElapsed(Duration duration) {
    final totalSeconds = duration.inSeconds.clamp(0, 86400 * 7);
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    final mm = minutes.toString().padLeft(2, '0');
    final ss = seconds.toString().padLeft(2, '0');
    if (hours > 0) {
      final hh = hours.toString().padLeft(2, '0');
      return '$hh:$mm:$ss';
    }
    return '$mm:$ss';
  }

  /// Splits [duration] into `(hours, minutes)` for localized display.
  static ({int hours, int minutes}) splitHoursMinutes(Duration duration) {
    final totalMinutes = duration.inMinutes.clamp(0, 24 * 60);
    return (hours: totalMinutes ~/ 60, minutes: totalMinutes % 60);
  }
}
