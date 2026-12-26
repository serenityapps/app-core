import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';

class _Deps {
  const _Deps(this.name);
  final String name;
}

class _Vm extends ChangeNotifier {
  bool disposed = false;

  @override
  void dispose() {
    disposed = true;
    super.dispose();
  }
}

void main() {
  testWidgets('AppScope hands its dependencies down', (tester) async {
    late String seen;
    await tester.pumpWidget(
      AppScope<_Deps>(
        dependencies: const _Deps('a'),
        child: Builder(
          builder: (context) {
            seen = AppScope.of<_Deps>(context).name;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(seen, 'a');

    // A new dependencies object notifies dependents.
    await tester.pumpWidget(
      AppScope<_Deps>(
        dependencies: const _Deps('b'),
        child: Builder(
          builder: (context) {
            seen = AppScope.of<_Deps>(context).name;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(seen, 'b');
  });

  testWidgets('AppScope.of throws without a scope', (tester) async {
    Object? caught;
    await tester.pumpWidget(
      Builder(
        builder: (context) {
          try {
            AppScope.of<_Deps>(context);
          } on FlutterError catch (e) {
            caught = e;
          }
          return const SizedBox();
        },
      ),
    );
    expect(caught, isA<FlutterError>());
  });

  testWidgets('ViewModelHost creates once and disposes with the route', (
    tester,
  ) async {
    var created = 0;
    late _Vm vm;
    Widget host() => ViewModelHost<_Vm>(
      create: (_) {
        created++;
        return vm = _Vm();
      },
      builder: (_, model) => const SizedBox(),
    );

    await tester.pumpWidget(host());
    await tester.pumpWidget(host());
    expect(created, 1);
    expect(vm.disposed, isFalse);

    await tester.pumpWidget(const SizedBox());
    expect(vm.disposed, isTrue);
  });
}
