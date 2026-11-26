import 'package:exam_clock/core/utils/exam_time_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ExamTimeFormatter', () {
    test('formatHourMinute pads single digits with leading zeros', () {
      expect(ExamTimeFormatter.formatHourMinute(9, 5), '09:05');
      expect(ExamTimeFormatter.formatHourMinute(10, 15), '10:15');
    });

    test(
      'formatElapsed formats under an hour as MM:SS and over as HH:MM:SS',
      () {
        expect(
          ExamTimeFormatter.formatElapsed(
            const Duration(minutes: 5, seconds: 9),
          ),
          '05:09',
        );
        expect(
          ExamTimeFormatter.formatElapsed(
            const Duration(hours: 2, minutes: 45, seconds: 3),
          ),
          '02:45:03',
        );
      },
    );

    test('splitHoursMinutes extracts hours and remaining minutes', () {
      final result = ExamTimeFormatter.splitHoursMinutes(
        const Duration(minutes: 165),
      );
      expect(result.hours, 2);
      expect(result.minutes, 45);
    });
  });
}
