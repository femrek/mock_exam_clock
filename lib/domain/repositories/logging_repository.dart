import 'package:exam_clock/core/error/failure.dart';
import 'package:fpdart/fpdart.dart';

/// Controls the active application logging pipeline (remote vs. local-only)
/// based on user consent.
abstract interface class LoggingRepository {
  /// Reconciles the logging pipeline for the given [allowRemoteLogging] flag.
  Future<Either<Failure, Unit>> setRemoteLoggingEnabled({
    required bool allowRemoteLogging,
  });
}
