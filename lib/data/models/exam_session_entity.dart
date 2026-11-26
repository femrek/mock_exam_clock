import 'package:objectbox/objectbox.dart';

/// ObjectBox local database entity for exam practice session history.
///
/// Records are permanently removed (hard delete) when deleted by the user.
@Entity()
class ExamSessionEntity {
  new({
    required this.presetId,
    required this.presetName,
    required this.plannedStartHour,
    required this.plannedStartMinute,
    required this.plannedEndHour,
    required this.plannedEndMinute,
    required this.startedAt,
    required this.endedAt,
    required this.actualElapsedSeconds,
    required this.status,
    this.id = 0,
  });

  @Id()
  int id;

  String presetId;
  String presetName;

  int plannedStartHour;
  int plannedStartMinute;
  int plannedEndHour;
  int plannedEndMinute;

  @Property(type: PropertyType.date)
  DateTime startedAt;

  @Property(type: PropertyType.date)
  DateTime endedAt;

  int actualElapsedSeconds;

  /// Persisted enum name of `ExamSessionStatus`.
  String status;
}
