import 'package:exam_clock/core/error/failure.dart';
import 'package:exam_clock/i18n/strings.g.dart';

/// Centralized mapper turning domain [Failure]s into localized UI messages.
abstract final class FailureMessageMapper {
  /// Returns a user-facing localized message for [failure].
  static String map(Failure failure, Translations translations) {
    return switch (failure) {
      ValidationFailure(:final message) =>
        message.isNotEmpty ? message : translations.errors.validation,
      StorageFailure() => translations.errors.storage,
      PlatformFailure() => translations.errors.platform,
      UnknownFailure() => translations.errors.unknown,
    };
  }
}
