import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';

void main() {
  group('Result', () {
    test('ok carries its value', () {
      const Result<int> r = Result.ok(3);
      expect(r, isA<Ok<int>>());
      expect((r as Ok<int>).value, 3);
      expect(r.toString(), 'Result<int>.ok(3)');
    });

    test('error carries its exception and stack trace', () {
      final trace = StackTrace.current;
      final Result<int> r = Result.error(const FormatException('bad'), trace);
      switch (r) {
        case Ok():
          fail('expected an error');
        case Error(:final error, :final stackTrace):
          expect(error, isA<FormatException>());
          expect(stackTrace, same(trace));
      }
      expect(r.toString(), startsWith('Result<int>.error('));
    });
  });

  group('Command0', () {
    test('reports running, then the result', () async {
      final command = Command0<int>(() async => const Result.ok(7));
      final seen = <bool>[];
      command.addListener(() => seen.add(command.running));

      await command.execute();

      expect(seen, [true, false]);
      expect(command.completed, isTrue);
      expect(command.error, isFalse);
      expect((command.result! as Ok<int>).value, 7);

      command.clearResult();
      expect(command.result, isNull);
      expect(command.completed, isFalse);
    });

    test('marks a failed run as error', () async {
      final command = Command0<int>(
        () async => Result.error(Exception('nope')),
      );
      await command.execute();
      expect(command.error, isTrue);
      expect(command.completed, isFalse);
    });

    test('ignores a second start while running', () async {
      var calls = 0;
      final command = Command0<void>(() async {
        calls++;
        await Future<void>.delayed(const Duration(milliseconds: 5));
        return const Result.ok(null);
      });
      await Future.wait([command.execute(), command.execute()]);
      expect(calls, 1);
    });

    test('does not notify after dispose while running', () async {
      final command = Command0<int>(() async {
        await Future<void>.delayed(const Duration(milliseconds: 5));
        return const Result.ok(1);
      });
      final run = command.execute();
      command.dispose();
      await expectLater(run, completes);
    });

    test('stops running when the action throws', () async {
      final command = Command0<int>(() async => throw StateError('bug'));
      await expectLater(command.execute(), throwsStateError);
      expect(command.running, isFalse);
      expect(command.result, isNull);
    });
  });

  test('Command1 passes its argument', () async {
    final command = Command1<String, int>((n) async => Result.ok('got $n'));
    await command.execute(4);
    expect((command.result! as Ok<String>).value, 'got 4');
  });
}
