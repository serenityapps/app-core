import 'key_value_store.dart';

/// What the user picked on the one-time support notice.
enum SupportChoice { support, rate, decline }

/// Decides when the one-time support notice appears and remembers the answer.
///
/// The notice shows once, ever, after [threshold] of foreground use counted
/// across sessions. Any answer, or dismissing it, retires it for good.
class SupportPromptController {
  SupportPromptController(
    this._store, {
    this.threshold = const Duration(minutes: 10),
  });

  static const _usageKey = 'serenity.usage_ms';
  static const _shownKey = 'serenity.support_prompt_shown';
  static const _choiceKey = 'serenity.support_prompt_choice';

  final KeyValueStore _store;
  final Duration threshold;

  Duration get usage => Duration(milliseconds: _store.getInt(_usageKey) ?? 0);

  bool get alreadyShown => _store.getBool(_shownKey) ?? false;

  SupportChoice? get choice {
    final name = _store.getString(_choiceKey);
    if (name == null) return null;
    for (final c in SupportChoice.values) {
      if (c.name == name) return c;
    }
    return null;
  }

  /// Adds foreground time. Call with the length of each foreground stretch.
  Future<void> addUsage(Duration elapsed) async {
    if (elapsed.isNegative || elapsed == Duration.zero) return;
    await _store.setInt(_usageKey, (usage + elapsed).inMilliseconds);
  }

  /// True when the notice should appear now.
  bool get shouldShow => !alreadyShown && usage >= threshold;

  /// Marks the notice as shown. Call before displaying it, so a crash or
  /// force-quit can never make it appear twice.
  Future<void> markShown() => _store.setBool(_shownKey, true);

  Future<void> recordChoice(SupportChoice choice) async {
    await markShown();
    await _store.setString(_choiceKey, choice.name);
  }
}
