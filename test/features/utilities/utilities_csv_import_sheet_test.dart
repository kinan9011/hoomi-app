import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_csv_import_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/glass/glass_test_app.dart';

class _MockRepo extends Mock implements UtilitiesRepository {}

class _MockDio extends Mock implements Dio {}

/// Wave 12: the CSV import sheet is a `GlassFooterSheet` with Cancel /
/// Import pinned in the footer.
void main() {
  setUp(disableGoogleFontsInTests);

  testWidgets('open, paste, Import sends the rows and shows the result; '
      'Cancel closes', (tester) async {
    final repo = _MockRepo();
    when(
      () => repo.importReadings(
        'm1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const ImportReadingsResult(imported: 2, failed: []),
    );
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dioProvider.overrideWithValue(_MockDio()),
          utilitiesRepositoryProvider.overrideWithValue(repo),
        ],
        child: MaterialApp(
          theme: glassTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showGlassFooterSheet<void>(
                  context,
                  builder: (_) => const UtilitiesCsvImportSheet(meterId: 'm1'),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(GlassFooterSheet), findsOneWidget);
    expect(find.text('Import CSV readings'), findsOneWidget);
    expect(find.widgetWithText(HButton, 'Download template'), findsOneWidget);
    HButton importButton() =>
        tester.widget<HButton>(find.widgetWithText(HButton, 'Import'));
    // Nothing pasted yet: Import is disabled.
    expect(importButton().onPressed, isNull);

    await tester.enterText(
      find.byType(TextField),
      'readingAt,value,readingType\n'
      '2026-01-01T00:00:00Z,10.5,cumulative\n'
      '2026-01-02T00:00:00Z,11.0,cumulative\n',
    );
    await tester.pump();
    expect(find.text('Header looks good'), findsOneWidget);
    expect(importButton().onPressed, isNotNull);

    await tester.tap(find.widgetWithText(HButton, 'Import'));
    await tester.pumpAndSettle();
    verify(
      () => repo.importReadings(
        'm1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(find.text('2 rows imported'), findsOneWidget);

    await tester.tap(find.widgetWithText(HButton, 'Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(GlassFooterSheet), findsNothing);
  });
}
