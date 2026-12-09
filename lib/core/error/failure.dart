/// A user-presentable failure. Messages must be safe to show in the UI and
/// must never contain raw exception text, tokens, or note content.
sealed class Failure {
  const Failure(this.message);
  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'Check your connection and try again.',
  ]);
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Please sign in again.']);
}

final class ServerFailure extends Failure {
  const ServerFailure([
    super.message = 'The server had a problem. Try again shortly.',
    this.statusCode,
  ]);
  final int? statusCode;
}

final class DatabaseFailure extends Failure {
  const DatabaseFailure([super.message = 'Could not access local data.']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong.']);
}
