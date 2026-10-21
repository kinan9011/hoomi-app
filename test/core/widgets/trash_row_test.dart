import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/trash_row.dart';

import 'glass/glass_test_app.dart';

/// Wave 12: the shared trash row (items trash + settings trash).
void main() {
  setUp(disableGoogleFontsInTests);

  Widget row({
    bool busy = false,
    VoidCallback? onRestore,
    VoidCallback? onDelete,
    int? daysLeft = 2,
  }) => TrashRow(
    name: 'Drill',
    hue: 200,
    details: 'Garage',
    daysLeft: daysLeft,
    daysLeftSemantics: 'Purged on 1 Nov',
    busy: busy,
    onRestore: onRestore,
    onDelete: onDelete,
  );

  testWidgets('phone: actions sit under the text and fire', (tester) async {
    var restored = 0;
    var deleted = 0;
    await pumpGlass(
      tester,
      row(onRestore: () => restored++, onDelete: () => deleted++),
    );

    expect(find.text('Drill'), findsOneWidget);
    expect(find.text('Garage'), findsOneWidget);
    expect(find.byType(HPill), findsOneWidget);
    // Stacked below 600 px: nothing in the trailing slot.
    expect(tester.widget<HRow>(find.byType(HRow)).trailing, isNull);

    await tester.tap(find.widgetWithText(HButton, 'Restore'));
    await tester.tap(find.byTooltip('Delete forever'));
    expect(restored, 1);
    expect(deleted, 1);
  });

  testWidgets('wide: actions are trailing; the pill reads its own label', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpGlass(
      tester,
      row(onRestore: () {}, onDelete: () {}),
      size: const Size(900, 600),
    );
    expect(tester.widget<HRow>(find.byType(HRow)).trailing, isNotNull);
    expect(find.bySemanticsLabel('Purged on 1 Nov'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('no callbacks: no actions; busy: a spinner instead', (
    tester,
  ) async {
    await pumpGlass(tester, row(daysLeft: null));
    expect(find.byType(HButton), findsNothing);
    expect(find.byType(HIconButton), findsNothing);
    expect(find.byType(HPill), findsNothing);

    await pumpGlass(tester, row(busy: true, onRestore: () {}, onDelete: () {}));
    expect(find.byType(HButton), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
