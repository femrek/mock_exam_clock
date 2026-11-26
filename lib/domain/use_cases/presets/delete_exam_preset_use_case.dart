import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Soft-deletes a custom exam preset while protecting official presets.
@injectable
class DeleteExamPresetUseCase with LoggerMixin<DeleteExamPresetUseCase> {
  new(this._repository);

  final ExamPresetRepository _repository;

  Future<Either<Failure, Unit>> call(ExamPreset preset) async {
    if (preset.isOfficial) {
      log.warning('Attempted to delete official preset: ${preset.id}');
      return const Left(
        ValidationFailure('Official presets cannot be deleted.'),
      );
    }

    log.info('Soft-deleting exam preset "${preset.name}" (${preset.id})');
    return await _repository.deletePreset(preset.id);
  }
}
