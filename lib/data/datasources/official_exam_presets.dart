import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/models/exam_reminder.dart';
import 'package:exam_clock/domain/models/exam_time.dart';

/// Official exam preset definitions (e.g., ÖSYM exams).
///
/// Edit the entries below to fill in or adjust the exact official start times,
/// end times, and reminder intervals (in minutes before the exam ends).
/// Every entry here is marked `isOfficial: true` so it cannot be accidentally
/// deleted from the UI, while users can still duplicate and customize it.
const List<ExamPreset> officialExamPresets = [
  ExamPreset(
    id: 'official_tyt',
    name: 'TYT',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 13, minute: 0),
    reminders: [
      ExamReminder(id: 'official_tyt_15', minutesBeforeEnd: 15),
      ExamReminder(id: 'official_tyt_5', minutesBeforeEnd: 5),
    ],
    isOfficial: true,
  ),
  ExamPreset(
    id: 'official_ayt',
    name: 'AYT',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 13, minute: 15),
    reminders: [
      ExamReminder(id: 'official_ayt_15', minutesBeforeEnd: 15),
      ExamReminder(id: 'official_ayt_5', minutesBeforeEnd: 5),
    ],
    isOfficial: true,
  ),
  ExamPreset(
    id: 'official_ydt',
    name: 'YDT',
    startTime: ExamTime(hour: 15, minute: 45),
    endTime: ExamTime(hour: 17, minute: 45),
    reminders: [
      ExamReminder(id: 'official_ydt_15', minutesBeforeEnd: 15),
      ExamReminder(id: 'official_ydt_5', minutesBeforeEnd: 5),
    ],
    isOfficial: true,
  ),
  ExamPreset(
    id: 'official_yds',
    name: 'YDS',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 13, minute: 15),
    reminders: [
      ExamReminder(id: 'official_yds_15', minutesBeforeEnd: 15),
      ExamReminder(id: 'official_yds_5', minutesBeforeEnd: 5),
    ],
    isOfficial: true,
  ),
  ExamPreset(
    id: 'official_kpss',
    name: 'KPSS',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 12, minute: 25),
    reminders: [
      ExamReminder(id: 'official_kpss_15', minutesBeforeEnd: 15),
      ExamReminder(id: 'official_kpss_5', minutesBeforeEnd: 5),
    ],
    isOfficial: true,
  ),
  ExamPreset(
    id: 'official_ales',
    name: 'ALES',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 12, minute: 45),
    reminders: [
      ExamReminder(id: 'official_ales_15', minutesBeforeEnd: 15),
      ExamReminder(id: 'official_ales_5', minutesBeforeEnd: 5),
    ],
    isOfficial: true,
  ),
  ExamPreset(
    id: 'official_dgs',
    name: 'DGS',
    startTime: ExamTime(hour: 10, minute: 15),
    endTime: ExamTime(hour: 12, minute: 30),
    reminders: [
      ExamReminder(id: 'official_dgs_15', minutesBeforeEnd: 15),
      ExamReminder(id: 'official_dgs_5', minutesBeforeEnd: 5),
    ],
    isOfficial: true,
  ),
];
