import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(Log.clear);

  test('keeps lines with their level, error included', () {
    Log.writeToDeveloper = false;
    Log.debug('d');
    Log.info('i');
    Log.warn('w', Exception('x'));
    Log.error('e');
    expect(Log.recent, [
      'DEBUG d',
      'INFO i',
      'WARN w | Exception: x',
      'ERROR e',
    ]);
  });

  test('keeps only the last 500 lines', () {
    Log.writeToDeveloper = false;
    for (var i = 0; i < Log.capacity + 20; i++) {
      Log.info('$i');
    }
    expect(Log.recent, hasLength(Log.capacity));
    expect(Log.recent.first, 'INFO 20');
  });

  test('writes to dart:developer when asked', () {
    Log.writeToDeveloper = true;
    for (final log in [Log.debug, Log.info]) {
      log('dev');
    }
    Log.warn('dev');
    Log.error('dev');
    expect(Log.recent, hasLength(4));
    Log.writeToDeveloper = false;
  });

  test('installErrorHandlers logs uncaught errors', () {
    final oldFlutter = FlutterError.onError;
    final oldPlatform = PlatformDispatcher.instance.onError;
    addTearDown(() {
      FlutterError.onError = oldFlutter;
      PlatformDispatcher.instance.onError = oldPlatform;
    });
    Log.writeToDeveloper = false;
    installErrorHandlers();

    FlutterError.onError!(
      FlutterErrorDetails(exception: Exception('framework')),
    );
    final handled = PlatformDispatcher.instance.onError!(
      Exception('async'),
      StackTrace.empty,
    );

    expect(handled, isTrue);
    expect(Log.recent, [
      'ERROR Flutter error | Exception: framework',
      'ERROR Uncaught error | Exception: async',
    ]);
  });
}
