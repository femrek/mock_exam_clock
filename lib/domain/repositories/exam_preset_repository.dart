import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for loading, saving, soft-deleting, and remembering the selected
/// exam preset.
abstract interface class ExamPresetRepository {
  /// Returns official presets followed by active (non-deleted) custom presets.
  Future<Either<Failure, List<ExamPreset>>> getPresets();

  /// Creates or updates a custom [preset].
  Future<Either<Failure, Unit>> savePreset(ExamPreset preset);

  /// Soft-deletes the custom preset matching [id].
  Future<Either<Failure, Unit>> deletePreset(String id);

  /// Returns the last selected preset ID, or `null` if none was saved yet.
  Future<Either<Failure, String?>> getSelectedPresetId();

  /// Persists [presetId] as the latest selected exam preset.
  Future<Either<Failure, Unit>> saveSelectedPresetId(String presetId);
}
