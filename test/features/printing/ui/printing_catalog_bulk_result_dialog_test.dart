import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_bulk_result_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Future<void> _pump(WidgetTester tester, Widget child, {Locale? locale}) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      theme: ThemeData.light(useMaterial3: false).copyWith(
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
      skipped: [CatalogImportSkip(externalId: 'c', reason: 'already_imported')],
      errors: [
        CatalogImportError(externalId: 'd', error: 'density must be positive'),
      ],
    );

    await _pump(tester, PrintingCatalogBulkResultDialog(result: result));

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

  testWidgets('name conflicts are listed; counters fit a phone in German', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final result = CatalogBulkImportResult(
      skipped: const [
        CatalogImportSkip(externalId: 'c', reason: 'already_imported'),
      ],
      conflicts: [
        CatalogConflict(
          externalId: 'x',
          existing: const ExistingFilamentSummary(id: 'e1', name: 'PLA Pro'),
          candidate: const CatalogCandidate(
            externalId: 'x',
            manufacturerExternalId: 'm',
            manufacturerName: 'M',
            name: 'PLA Pro',
            material: 'PLA',
            density: 1.24,
            diameter: 1.75,
            colorName: 'Red',
          ),
        ),
      ],
    );

    await _pump(
      tester,
      PrintingCatalogBulkResultDialog(result: result),
      locale: const Locale('de'),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Namenskonflikte (1)'), findsOneWidget);
    // Skipped counter includes the conflict.
    expect(find.text('2'), findsOneWidget);
  });
}
