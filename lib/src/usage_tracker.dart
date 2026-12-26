import 'dart:async';

import 'package:flutter/widgets.dart';

import 'support_prompt.dart';

/// Counts foreground time and reports it to a [SupportPromptController].
///
/// Only time with the app resumed counts; background time never does.
class UsageTracker with WidgetsBindingObserver {
  UsageTracker(this._controller, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final SupportPromptController _controller;
  final DateTime Function() _clock;
  DateTime? _resumedAt;

  /// Writes run one after another, so a quick pause and resume can't lose time.
  Future<void> _pending = Future<void>.value();

  void start() {
    WidgetsBinding.instance.addObserver(this);
    _resumedAt = _clock();
  }

  Future<void> stop() async {
    WidgetsBinding.instance.removeObserver(this);
    await _flush();
  }

  /// Records time so far without stopping, for example before checking
  /// [SupportPromptController.shouldShow].
  Future<void> checkpoint() async {
    await _flush();
    _resumedAt = _clock();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _resumedAt ??= _clock();
    } else {
      unawaited(_flush());
    }
  }

  Future<void> _flush() {
    final since = _resumedAt;
    _resumedAt = null;
    if (since != null) {
      final elapsed = _clock().difference(since);
      // A failed earlier write must not block later ones; its own caller sees the error.
      _pending = _pending
          .catchError((Object _) {})
          .then((_) => _controller.addUsage(elapsed));
    }
    return _pending;
  }
}
