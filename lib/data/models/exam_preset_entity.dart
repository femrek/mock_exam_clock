import 'package:objectbox/objectbox.dart';

/// ObjectBox local database entity for user-created exam presets.
///
/// Uses soft deletion ([isDeleted] + [deletedAt]) so past session history
/// entries can continue referencing the preset safely.
@Entity()
class ExamPresetEntity {
  new({
    required this.presetId,
    required this.name,
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
    required this.remindersJson,
    required this.createdAt,
    required this.updatedAt,
    this.obxId = 0,
    this.isDeleted = false,
    this.deletedAt,
  });

  @Id()
  int obxId;

  @Unique()
  String presetId;

  String name;

  int startHour;
  int startMinute;
  int endHour;
  int endMinute;

  /// JSON-encoded list of reminder DTOs.
  String remindersJson;

  bool isDeleted;

  @Property(type: PropertyType.date)
  DateTime? deletedAt;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;
}
