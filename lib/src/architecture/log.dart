import 'dart:collection';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Severity of a [Log] line.
enum LogLevel { debug, info, warn, error }

/// The only way serenityapps code logs. Nothing leaves the device: debug
/// builds also write to `dart:developer`, and every build keeps the last
/// [capacity] lines in memory only, for a future "copy diagnostics" action.
abstract final class Log {
  /// How many lines are kept.
  static const int capacity = 500;

  static final Queue<String> _lines = Queue<String>();

  /// Whether lines also go to `dart:developer`. True outside release builds.
  @visibleForTesting
  static bool writeToDeveloper = !kReleaseMode;

  static void debug(String message) => _add(LogLevel.debug, message);

  static void info(String message) => _add(LogLevel.info, message);

  static void warn(String message, [Object? error, StackTrace? stackTrace]) =>
      _add(LogLevel.warn, message, error, stackTrace);

  static void error(String message, [Object? error, StackTrace? stackTrace]) =>
      _add(LogLevel.error, message, error, stackTrace);

  /// The kept lines, oldest first.
  static List<String> get recent => List.unmodifiable(_lines);

  @visibleForTesting
  static void clear() => _lines.clear();

  static void _add(
    LogLevel level,
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    final line = StringBuffer('${level.name.toUpperCase()} $message');
    if (error != null) line.write(' | $error');
    _lines.addLast(line.toString());
    while (_lines.length > capacity) {
      _lines.removeFirst();
    }
    if (writeToDeveloper) {
      developer.log(
        message,
        name: 'serenity',
        level: _developerLevel(level),
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  // Levels as package:logging numbers them, which DevTools understands.
  static int _developerLevel(LogLevel level) => switch (level) {
    LogLevel.debug => 500,
    LogLevel.info => 800,
    LogLevel.warn => 900,
    LogLevel.error => 1000,
  };
}
