import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_action_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('renders 6 server-bulk actions + delete + export', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: LocationBulkActionSheet(locationId: 'loc-1', selectedCount: 3),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('bulkActionDropdown')));
    await tester.pumpAndSettle();
    expect(find.text('Move'), findsWidgets);
    expect(find.text('Add tags'), findsWidgets);
    expect(find.text('Remove tags'), findsWidgets);
    expect(find.text('Set field'), findsWidgets);
    expect(find.text('Create maintenance'), findsWidgets);
    expect(find.text('Duplicate'), findsWidgets);
    expect(find.text('Delete'), findsWidgets);
    expect(find.text('Export'), findsWidgets);
  });
}