import 'package:mindnote/core/error/failure.dart';

/// Outcome of an operation that can fail with a [Failure].
///
/// Repositories return this instead of throwing, so the UI layer never has to
/// deal with raw exceptions. Use Dart 3 pattern matching to consume it.
sealed class Result<T> {
  const Result();

  R fold<R>(
    R Function(Failure failure) onFailure,
    R Function(T value) onSuccess,
  ) => switch (this) {
    Ok<T>(:final value) => onSuccess(value),
    Err<T>(:final failure) => onFailure(failure),
  };
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}
