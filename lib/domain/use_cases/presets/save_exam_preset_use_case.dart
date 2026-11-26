import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Validates and persists a custom exam preset.
@injectable
class SaveExamPresetUseCase with LoggerMixin<SaveExamPresetUseCase> {
  new(this._repository);

  final ExamPresetRepository _repository;

  Future<Either<Failure, Unit>> call(ExamPreset preset) async {
    if (preset.isOfficial) {
      log.warning('Attempted to overwrite official preset: ${preset.id}');
      return const Left(
        ValidationFailure('Official presets cannot be modified.'),
      );
    }

    final trimmedName = preset.name.trim();
    if (trimmedName.isEmpty) {
      log.warning('Preset validation failed: empty name');
      return const Left(ValidationFailure('Preset name cannot be empty.'));
    }

    final durationMinutes = preset.duration.inMinutes;
    if (durationMinutes <= 0) {
      log.warning('Preset validation failed: endTime must be after startTime');
      return const Left(
        ValidationFailure('End time must be after start time.'),
      );
    }

    for (final reminder in preset.reminders) {
      if (reminder.minutesBeforeEnd <= 0 ||
          reminder.minutesBeforeEnd >= durationMinutes) {
        log.warning(
          'Preset validation failed: invalid reminder '
          '${reminder.minutesBeforeEnd}m for duration ${durationMinutes}m',
        );
        return const Left(
          ValidationFailure(
            'Reminders must be greater than 0 and shorter than exam duration.',
          ),
        );
      }
    }

    final normalized = preset.copyWith(name: trimmedName);
    log.info('Saving exam preset "${normalized.name}" (${normalized.id})');
    return await _repository.savePreset(normalized);
  }
}
