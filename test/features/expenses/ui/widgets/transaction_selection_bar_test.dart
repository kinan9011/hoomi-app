import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_selection_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: child),
      );

  testWidgets('Delete is enabled when count > 0', (tester) async {
    var cleared = 0;
    var deleted = 0;
    await tester.pumpWidget(wrap(TransactionSelectionBar(
      selectedCount: 3,
      onClear: () => cleared++,
      onDelete: () => deleted++,
    )));
    final deleteBtn = tester.widget<IconButton>(find.widgetWithIcon(IconButton, Icons.delete));
    expect(deleteBtn.onPressed, isNotNull);

    await tester.tap(find.widgetWithIcon(IconButton, Icons.delete));
    await tester.pump();
    expect(deleted, 1);

    await tester.tap(find.widgetWithIcon(IconButton, Icons.close));
    await tester.pump();
    expect(cleared, 1);
  });

  testWidgets('Delete is disabled when count is 0', (tester) async {
    await tester.pumpWidget(wrap(TransactionSelectionBar(
      selectedCount: 0,
      onClear: () {},
      onDelete: () {},
    )));
    final deleteBtn = tester.widget<IconButton>(find.widgetWithIcon(IconButton, Icons.delete));
    expect(deleteBtn.onPressed, isNull);
  });
}