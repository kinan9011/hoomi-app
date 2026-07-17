import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_maintenance_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('submits MaintenanceEntryCreate with entered values', (
    tester,
  ) async {
    MaintenanceEntryCreate? captured;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: LocationBulkMaintenanceSheet(
            count: 3,
            onSubmit: (body) {
              captured = body;
              Navigator.of(tester.element(find.byType(FilledButton))).pop();
            },
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField).at(0), 'Oil change');
    await tester.enterText(find.byType(TextField).at(1), '0');
    await tester.tap(find.byKey(const Key('applyButton')));
    await tester.pumpAndSettle();
    expect(captured, isNotNull);
    expect(captured!.name, 'Oil change');
  });
}
