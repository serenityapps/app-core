import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';

void main() {
  late MemoryKeyValueStore store;
  late SupportPromptController controller;

  setUp(() {
    store = MemoryKeyValueStore();
    controller = SupportPromptController(store);
  });

  test('does not show before 10 minutes of use', () async {
    await controller.addUsage(const Duration(minutes: 9, seconds: 59));
    expect(controller.shouldShow, isFalse);
  });

  test('shows at 10 minutes summed across sessions', () async {
    await controller.addUsage(const Duration(minutes: 4));
    await SupportPromptController(store).addUsage(const Duration(minutes: 6));
    expect(SupportPromptController(store).shouldShow, isTrue);
  });

  test('never shows again once shown, even without an answer', () async {
    await controller.addUsage(const Duration(minutes: 30));
    await controller.markShown();
    expect(SupportPromptController(store).shouldShow, isFalse);
  });

  test('records each choice and retires the notice', () async {
    for (final choice in SupportChoice.values) {
      final s = MemoryKeyValueStore();
      final c = SupportPromptController(s);
      await c.addUsage(const Duration(minutes: 10));
      await c.recordChoice(choice);
      expect(c.choice, choice);
      expect(c.shouldShow, isFalse);
    }
  });

  test('ignores negative and zero durations', () async {
    await controller.addUsage(const Duration(minutes: -5));
    await controller.addUsage(Duration.zero);
    expect(controller.usage, Duration.zero);
  });

  test('unknown stored choice reads as null', () async {
    await store.setString('serenity.support_prompt_choice', 'bogus');
    expect(controller.choice, isNull);
  });
}
