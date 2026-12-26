import 'package:flutter/foundation.dart';

import 'log.dart';

/// Sends uncaught errors to the local [Log] only. Call once in `main()`,
/// after `WidgetsFlutterBinding.ensureInitialized()`.
///
/// Framework errors still reach the console in debug builds through the
/// default presenter.
void installErrorHandlers() {
  FlutterError.onError = (details) {
    Log.error('Flutter error', details.exception, details.stack);
    if (kDebugMode) FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    Log.error('Uncaught error', error, stackTrace);
    return true;
  };
}
