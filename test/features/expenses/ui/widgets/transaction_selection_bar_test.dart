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

  ButtonStyleButton deleteButton(WidgetTester tester) =>
      tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.byIcon(Icons.delete_outline),
          matching: find.bySubtype<ButtonStyleButton>(),
        ),
      );

  testWidgets('Delete is enabled when count > 0', (tester) async {
    var cleared = 0;
    var deleted = 0;
    await tester.pumpWidget(
      wrap(
        TransactionSelectionBar(
          selectedCount: 3,
          onClear: () => cleared++,
          onDelete: () => deleted++,
        ),
      ),
    );
    expect(find.text('3 selected'), findsOneWidget);
    expect(deleteButton(tester).onPressed, isNotNull);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pump();
    expect(deleted, 1);

    await tester.tap(find.widgetWithIcon(IconButton, Icons.close));
    await tester.pump();
    expect(cleared, 1);
  });

  testWidgets('Delete is disabled when count is 0', (tester) async {
    await tester.pumpWidget(
      wrap(
        TransactionSelectionBar(
          selectedCount: 0,
          onClear: () {},
          onDelete: () {},
        ),
      ),
    );
    expect(deleteButton(tester).onPressed, isNull);
  });
}
