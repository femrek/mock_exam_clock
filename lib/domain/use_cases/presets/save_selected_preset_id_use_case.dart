import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Persists the ID of the currently selected exam preset.
@injectable
class SaveSelectedPresetIdUseCase
    with LoggerMixin<SaveSelectedPresetIdUseCase> {
  new(this._repository);

  final ExamPresetRepository _repository;

  Future<Either<Failure, Unit>> call(String presetId) {
    log.fine('Persisting selected exam preset ID: $presetId');
    return _repository.saveSelectedPresetId(presetId);
  }
}
