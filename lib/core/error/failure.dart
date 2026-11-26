/// Pure-Dart sealed error hierarchy crossing Data -> Domain -> UI.
sealed class Failure {
  const new(this.message);

  final String message;
}

/// Represents a domain or input validation failure.
final class ValidationFailure extends Failure {
  const new(super.message);
}

/// Represents a local storage persistence or query failure.
final class StorageFailure extends Failure {
  const new(super.message);
}

/// Represents a platform or device-control failure (DND, wakelock, audio).
final class PlatformFailure extends Failure {
  const new(super.message);
}

/// Represents an unexpected or uncategorized failure.
final class UnknownFailure extends Failure {
  const new(super.message);
}
