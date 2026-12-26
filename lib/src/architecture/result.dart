// Adapted from flutter/samples (compass_app/app/lib/utils/result.dart),
// Copyright 2024 The Flutter team, BSD-3-Clause. See NOTICE.

/// The outcome of a call that can fail in an expected way.
///
/// Callers `switch` on it:
///
/// ```dart
/// switch (await repo.load()) {
///   case Ok(:final value): show(value);
///   case Error(:final error): showFailure(error);
/// }
/// ```
sealed class Result<T> {
  const Result();

  /// A successful result holding [value].
  const factory Result.ok(T value) = Ok<T>._;

  /// A failed result holding [error] and, when known, its [stackTrace].
  const factory Result.error(Exception error, [StackTrace? stackTrace]) =
      Error<T>._;
}

/// A successful [Result].
final class Ok<T> extends Result<T> {
  const Ok._(this.value);

  final T value;

  @override
  String toString() => 'Result<$T>.ok($value)';
}

/// A failed [Result].
///
/// This name shadows `dart:core`'s `Error` where `serenity_core` is imported,
/// as in flutter/samples. Code that must name the core class can import
/// `dart:core` with a prefix.
final class Error<T> extends Result<T> {
  const Error._(this.error, [this.stackTrace]);

  final Exception error;
  final StackTrace? stackTrace;

  @override
  String toString() => 'Result<$T>.error($error)';
}
