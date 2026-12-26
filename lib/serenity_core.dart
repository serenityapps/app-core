/// Shared app plumbing for serenityapps: the one-time support notice,
/// foreground usage tracking, store links, and the architecture basics
/// (Result, commands, view model host, app scope, logging).
library;

export 'src/architecture/app_scope.dart';
export 'src/architecture/command.dart';
export 'src/architecture/error_handlers.dart';
export 'src/architecture/log.dart';
export 'src/architecture/result.dart';
export 'src/architecture/view_model_host.dart';
export 'src/key_value_store.dart';
export 'src/store_links.dart';
export 'src/support_notice.dart';
export 'src/support_prompt.dart';
export 'src/usage_tracker.dart';
