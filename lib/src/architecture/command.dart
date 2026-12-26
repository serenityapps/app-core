// Adapted from flutter/samples (compass_app/app/lib/utils/command.dart),
// Copyright 2024 The Flutter team, BSD-3-Clause. See NOTICE.

import 'package:flutter/foundation.dart';

import 'result.dart';

/// An action a view model exposes to its screen: it reports [running],
/// keeps the last [result], and ignores a second start while running.
abstract class Command<T> extends ChangeNotifier {
  bool _running = false;
  bool _disposed = false;
  Result<T>? _result;

  /// True while the action runs.
  bool get running => _running;

  /// True when the last run failed.
  bool get error => _result is Error<T>;

  /// True when the last run succeeded.
  bool get completed => _result is Ok<T>;

  /// The last run's result, or null before the first run or after [clearResult].
  Result<T>? get result => _result;

  /// Forgets the last result, for example after the screen showed it.
  void clearResult() {
    _result = null;
    _notify();
  }

  Future<void> _run(Future<Result<T>> Function() action) async {
    if (_running) return;
    _running = true;
    _result = null;
    _notify();
    try {
      _result = await action();
    } finally {
      _running = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// A [Command] that takes no argument.
class Command0<T> extends Command<T> {
  Command0(this._action);

  final Future<Result<T>> Function() _action;

  /// Runs the action unless it is already running.
  Future<void> execute() => _run(_action);
}

/// A [Command] that takes one argument of type [A].
class Command1<T, A> extends Command<T> {
  Command1(this._action);

  final Future<Result<T>> Function(A argument) _action;

  /// Runs the action with [argument] unless it is already running.
  Future<void> execute(A argument) => _run(() => _action(argument));
}
