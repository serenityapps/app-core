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
      _flush();
    }
  }

  Future<void> _flush() async {
    final since = _resumedAt;
    _resumedAt = null;
    if (since == null) return;
    await _controller.addUsage(_clock().difference(since));
  }
}
