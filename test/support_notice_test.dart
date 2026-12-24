import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_ui/serenity_ui.dart';

void main() {
  testWidgets('three equal, labeled choices that report the pick', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    final picks = <SupportChoice>[];
    await tester.pumpWidget(
      SerenityApp(
        title: 'test',
        home: SingleChildScrollView(
          child: SupportNotice(
            strings: SupportNoticeStrings.english,
            onChoice: picks.add,
          ),
        ),
      ),
    );

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));

    const s = SupportNoticeStrings.english;
    final sizes = [
      s.support,
      s.rate,
      s.decline,
    ].map((label) => tester.getSize(find.bySemanticsLabel(label))).toSet();
    expect(sizes, hasLength(1), reason: 'buttons must be the same size');

    await tester.tap(find.text(s.support));
    await tester.tap(find.text(s.rate));
    await tester.tap(find.text(s.decline));
    expect(picks, SupportChoice.values);
    handle.dispose();
  });
}
