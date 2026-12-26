import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('counts only resumed time', () async {
    var now = DateTime(2026);
    final controller = SupportPromptController(MemoryKeyValueStore());
    final tracker = UsageTracker(controller, clock: () => now)..start();

    now = now.add(const Duration(minutes: 3));
    tracker.didChangeAppLifecycleState(AppLifecycleState.paused);
    await Future<void>.delayed(Duration.zero);

    now = now.add(const Duration(hours: 2)); // in background
    tracker.didChangeAppLifecycleState(AppLifecycleState.resumed);

    now = now.add(const Duration(minutes: 7));
    await tracker.stop();

    expect(controller.usage, const Duration(minutes: 10));
    expect(controller.shouldShow, isTrue);
  });

  test('checkpoint records time without stopping', () async {
    var now = DateTime(2026);
    final controller = SupportPromptController(MemoryKeyValueStore());
    final tracker = UsageTracker(controller, clock: () => now)..start();

    now = now.add(const Duration(minutes: 5));
    await tracker.checkpoint();
    expect(controller.usage, const Duration(minutes: 5));

    now = now.add(const Duration(minutes: 1));
    await tracker.stop();
    expect(controller.usage, const Duration(minutes: 6));
  });

  test('quick pause and resume loses no time (G4)', () async {
    var now = DateTime(2026);
    final controller = SupportPromptController(_SlowStore());
    final tracker = UsageTracker(controller, clock: () => now)..start();

    // Two flushes start before the first write has landed.
    now = now.add(const Duration(minutes: 2));
    tracker.didChangeAppLifecycleState(AppLifecycleState.inactive);
    tracker.didChangeAppLifecycleState(AppLifecycleState.resumed);
    now = now.add(const Duration(minutes: 3));
    tracker.didChangeAppLifecycleState(AppLifecycleState.paused);

    await tracker.stop();
    expect(controller.usage, const Duration(minutes: 5));
  });
}

/// A store whose writes land only after a delay, like a disk-backed one.
class _SlowStore implements KeyValueStore {
  final MemoryKeyValueStore _inner = MemoryKeyValueStore();

  @override
  int? getInt(String key) => _inner.getInt(key);
  @override
  bool? getBool(String key) => _inner.getBool(key);
  @override
  String? getString(String key) => _inner.getString(key);
  @override
  Future<void> setInt(String key, int value) => Future<void>.delayed(
    const Duration(milliseconds: 5),
    () => _inner.setInt(key, value),
  );
  @override
  Future<void> setBool(String key, bool value) => _inner.setBool(key, value);
  @override
  Future<void> setString(String key, String value) =>
      _inner.setString(key, value);
}
