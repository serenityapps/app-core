import 'package:flutter/widgets.dart';

/// Makes the app's dependencies (an immutable object built in `main.dart`)
/// reachable from any widget below it, without globals.
class AppScope<T extends Object> extends InheritedWidget {
  const AppScope({super.key, required this.dependencies, required super.child});

  final T dependencies;

  /// The nearest [AppScope] of type [T]'s dependencies.
  ///
  /// Throws a [FlutterError] when there is none: that is a programming error.
  static T of<T extends Object>(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope<T>>();
    if (scope == null) {
      throw FlutterError('No AppScope<$T> above this widget.');
    }
    return scope.dependencies;
  }

  @override
  bool updateShouldNotify(AppScope<T> oldWidget) =>
      !identical(dependencies, oldWidget.dependencies);
}
