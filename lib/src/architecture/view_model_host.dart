import 'package:flutter/widgets.dart';

/// Creates a view model once, hands it to [builder] and disposes it with the
/// route, so no view model outlives its screen.
class ViewModelHost<T extends ChangeNotifier> extends StatefulWidget {
  const ViewModelHost({super.key, required this.create, required this.builder});

  /// Called once, when the host is first built.
  final T Function(BuildContext context) create;

  /// Builds the screen. It rebuilds when the host's parent rebuilds; wrap
  /// parts in a `ListenableBuilder` to rebuild on view model changes.
  final Widget Function(BuildContext context, T viewModel) builder;

  @override
  State<ViewModelHost<T>> createState() => _ViewModelHostState<T>();
}

class _ViewModelHostState<T extends ChangeNotifier>
    extends State<ViewModelHost<T>> {
  T? _viewModel;

  @override
  Widget build(BuildContext context) {
    final viewModel = _viewModel ??= widget.create(context);
    return widget.builder(context, viewModel);
  }

  @override
  void dispose() {
    _viewModel?.dispose();
    super.dispose();
  }
}
