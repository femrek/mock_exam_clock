import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/models/exam_preset.dart';
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Retrieves all official and active custom exam presets.
@injectable
class GetExamPresetsUseCase with LoggerMixin<GetExamPresetsUseCase> {
  new(this._repository);

  final ExamPresetRepository _repository;

  Future<Either<Failure, List<ExamPreset>>> call() {
    log.fine('Loading exam presets');
    return _repository.getPresets();
  }
}
