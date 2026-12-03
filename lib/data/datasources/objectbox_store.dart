import 'package:exam_clock/data/datasources/objectbox.g.dart';
import 'package:exam_clock/data/models/exam_preset_entity.dart';
import 'package:exam_clock/data/models/exam_session_entity.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Wrapper around the local ObjectBox [Store] exposing typed boxes.
class ObjectBoxStore {
  /// Creates an [ObjectBoxStore] from an already opened [store] (for tests).
  factory fromStore(Store store) => ObjectBoxStore._(store);

  new _(this.store)
    : presetBox = Box<ExamPresetEntity>(store),
      sessionBox = Box<ExamSessionEntity>(store);

  /// macOS App Group ID required by ObjectBox when App Sandbox is enabled.
  /// Must match `com.apple.security.application-groups` in macOS entitlements
  /// and stay short (<= 19 chars) for macOS POSIX semaphore name limits.
  static const String _macosApplicationGroup = 'dev.femrek.obx';

  /// Opens the persistent ObjectBox store in the app documents directory.
  static Future<ObjectBoxStore> create() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final store = await openStore(
      directory: p.join(docsDir.path, 'exam_clock_obx'),
      macosApplicationGroup: _macosApplicationGroup,
    );
    return ObjectBoxStore._(store);
  }

  final Store store;
  final Box<ExamPresetEntity> presetBox;
  final Box<ExamSessionEntity> sessionBox;

  /// Closes the underlying ObjectBox store.
  void close() => store.close();
}
