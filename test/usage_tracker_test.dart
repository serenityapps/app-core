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
}
