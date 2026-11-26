import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Retrieves the ID of the last selected exam preset.
@injectable
class GetSelectedPresetIdUseCase with LoggerMixin<GetSelectedPresetIdUseCase> {
  new(this._repository);

  final ExamPresetRepository _repository;

  Future<Either<Failure, String?>> call() {
    log.fine('Loading last selected exam preset ID');
    return _repository.getSelectedPresetId();
  }
}
