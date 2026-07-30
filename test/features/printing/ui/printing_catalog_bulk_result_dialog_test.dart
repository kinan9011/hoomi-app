import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_bulk_result_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Future<void> _pump(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData.light().copyWith(
        useMaterial3: false,
        splashFactory: NoSplash.splashFactory,
        extensions: [HoomiColors.light],
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (_) => child),
    ),
  );
}

void main() {
  testWidgets('renders imported/skipped/errors counts and expandable details', (
    tester,
  ) async {
    final result = const CatalogBulkImportResult(
      imported: [
        CatalogImportSuccess(externalId: 'a', id: 'fil-1'),
        CatalogImportSuccess(externalId: 'b', id: 'fil-2'),
      ],
      skipped: [
        CatalogImportSkip(externalId: 'c', reason: 'already_imported'),
      ],
      errors: [
        CatalogImportError(externalId: 'd', error: 'density must be positive'),
      ],
    );

    await _pump(
      tester,
      PrintingCatalogBulkResultDialog(result: result),
    );

    expect(find.text('Bulk import results'), findsOneWidget);
    // Counts (digits only) — '2', '1', '1'.
    expect(find.text('2'), findsOneWidget);
    expect(find.text('1'), findsNWidgets(2));
    // Section labels render even if ExpansionTile content is clipped.
    expect(find.text('Imported'), findsOneWidget);
    expect(find.text('Skipped'), findsOneWidget);
    expect(find.text('Errors'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
  });
}
