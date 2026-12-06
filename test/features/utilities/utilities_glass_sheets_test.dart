import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_columns_sheet.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_list_enums.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_sort_sheet.dart';

import '../../core/widgets/glass/glass_test_app.dart';

/// Wave 12: the utilities sort and columns sheets use glass primitives
/// inside a `showGlassSheet` frame (no RadioListTile / CheckboxListTile).
void main() {
  setUp(disableGoogleFontsInTests);

  Future<T?> open<T>(WidgetTester tester, String title, WidgetBuilder b) async {
    T? result;
    await pumpGlass(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async => result = await showGlassSheet<T>(
            context,
            title: title,
            builder: b,
          ),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return result;
  }

  testWidgets('sort: pick a key, flip the direction, Apply pops both', (
    tester,
  ) async {
    ({UtilitiesSortKey key, bool asc})? picked;
    await pumpGlass(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async =>
              picked = await showGlassSheet<({UtilitiesSortKey key, bool asc})>(
                context,
                title: 'Sort',
                builder: (_) => const UtilitiesSortSheet(
                  currentKey: UtilitiesSortKey.name,
                  currentAsc: true,
                ),
              ),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(RadioListTile<UtilitiesSortKey>), findsNothing);
    expect(find.byType(SwitchListTile), findsNothing);
    expect(
      tester.widget<HChip>(find.widgetWithText(HChip, 'Name')).selected,
      isTrue,
    );
    await tester.tap(find.widgetWithText(HChip, 'Cost'));
    await tester.tap(find.text('Ascending'));
    await tester.pump();
    expect(tester.widget<HToggle>(find.byType(HToggle)).value, isFalse);
    await tester.tap(find.widgetWithText(HButton, 'Apply'));
    await tester.pumpAndSettle();
    expect(picked, (key: UtilitiesSortKey.cost, asc: false));
  });

  testWidgets('columns: toggles chips but never drops the last one', (
    tester,
  ) async {
    Set<UtilitiesTableColumn>? applied;
    await open<void>(
      tester,
      'Columns',
      (_) => UtilitiesColumnsSheet(
        initialColumns: {UtilitiesTableColumn.name},
        onApply: (c) => applied = c,
      ),
    );
    expect(find.byType(CheckboxListTile), findsNothing);
    // The only selected column stays selected.
    await tester.tap(find.widgetWithText(HChip, 'Name'));
    await tester.tap(find.widgetWithText(HChip, 'Cost'));
    await tester.pump();
    await tester.tap(find.widgetWithText(HButton, 'Apply'));
    await tester.pumpAndSettle();
    expect(applied, {UtilitiesTableColumn.name, UtilitiesTableColumn.cost});
    expect(find.byType(UtilitiesColumnsSheet), findsNothing);
  });
}
