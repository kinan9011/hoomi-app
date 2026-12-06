// Widget tests for WardrobeImportScreen (Wave 6): source visibility per
// capability, staging into a preview, apply navigation to the edit route
// (the server persists the accepted fields, WR57), and discard.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_import_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/transfer/wardrobe_import_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockTransferRepository extends Mock
    implements WardrobeTransferRepository {}

void main() {
  late _MockTransferRepository repository;
  Map<String, String>? capturedExtra;

  setUpAll(() {
    registerFallbackValue(
      const WardrobeImportDecision(fieldKey: 'name', status: 'accepted'),
    );
  });

  setUp(() {
    repository = _MockTransferRepository();
    capturedExtra = null;
  });

  Future<void> pumpScreen(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    double textScale = 1,
  }) async {
    final router = GoRouter(
      initialLocation: '/wardrobe/import',
      routes: [
        GoRoute(
          path: '/wardrobe/import',
          builder: (context, state) => const WardrobeImportScreen(),
        ),
        GoRoute(
          path: '/wardrobe/items/:id/edit',
          builder: (context, state) {
            capturedExtra = state.extra as Map<String, String>?;
            return const Text('edit-screen-opened');
          },
        ),
      ],
    );
    addTearDown(router.dispose);

    // Tall enough that the screen's lazily built bottom buttons exist
    // (unless a test set its own size).
    if (tester.view.physicalSize.width >= 2000) {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    }
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeTransferRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp.router(
          locale: locale,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('only capability-true sources are offered; email never appears; '
      'spreadsheet always shows (no capability flag)', (tester) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeImportCapabilities(
        paste: true,
        barcode: false,
        url: true,
        email: true, // no email import flow in the app
      ),
    );

    await pumpScreen(tester);

    expect(find.text('Paste text'), findsOneWidget);
    expect(find.text('Product link'), findsOneWidget);
    expect(find.text('Barcode'), findsNothing);
    expect(find.textContaining('Email'), findsNothing);
    expect(find.text('Spreadsheet'), findsOneWidget);
  });

  testWidgets('staging paste shows a preview with fields checked by default', (
    tester,
  ) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeImportCapabilities(paste: true));
    when(
      () =>
          repository.stagePaste(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeImportPreview(
        sourceId: 'src-1',
        sourceType: 'paste',
        sourceRef: 'paste',
        fields: [
          WardrobeImportField(
            fieldKey: 'name',
            value: 'Wool coat',
            kind: 'paste',
            status: 'pending',
          ),
        ],
      ),
    );

    await pumpScreen(tester);
    await tester.tap(find.text('Paste text'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Brand: X, Name: Wool coat');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Field keys are shown as localized labels, never raw keys.
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('name'), findsNothing);
    expect(find.text('Wool coat'), findsOneWidget);
    final toggle = tester.widget<HToggle>(find.byType(HToggle));
    expect(toggle.value, isTrue);
    verifyNever(
      () => repository.apply(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('apply navigates to the edit route without a prefill extra', (
    tester,
  ) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeImportCapabilities(paste: true));
    when(
      () =>
          repository.stagePaste(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeImportPreview(
        sourceId: 'src-1',
        sourceType: 'paste',
        sourceRef: 'paste',
        fields: [
          WardrobeImportField(
            fieldKey: 'name',
            value: 'Wool coat',
            kind: 'paste',
            status: 'pending',
          ),
        ],
      ),
    );
    when(
      () => repository.apply(
        'src-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => 'item-9');

    await pumpScreen(tester);
    await tester.tap(find.text('Paste text'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Brand: X');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add item'));
    await tester.pumpAndSettle();

    expect(find.text('edit-screen-opened'), findsOneWidget);
    expect(capturedExtra, isNull);
  });

  testWidgets('discard rejects the staged source', (tester) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeImportCapabilities(paste: true));
    when(
      () =>
          repository.stagePaste(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeImportPreview(
        sourceId: 'src-1',
        sourceType: 'paste',
        sourceRef: 'paste',
        fields: [
          WardrobeImportField(
            fieldKey: 'name',
            value: 'Wool coat',
            kind: 'paste',
            status: 'pending',
          ),
        ],
      ),
    );
    when(
      () => repository.reject('src-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});

    await pumpScreen(tester);
    await tester.tap(find.text('Paste text'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Brand: X');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();

    verify(
      () => repository.reject('src-1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    // Back to the source picker.
    expect(find.text('Paste text'), findsOneWidget);
  });

  Future<void> pickCsv(WidgetTester tester, String csv) async {
    final container = ProviderScope.containerOf(
      tester.element(find.byType(WardrobeImportScreen)),
    );
    container
        .read(wardrobeImportControllerProvider.notifier)
        .pickSpreadsheet(bytes: utf8.encode(csv), filename: 'closet.csv');
    await tester.pumpAndSettle();
  }

  testWidgets('spreadsheet mapping upload shows the result summary with '
      'per-row errors (driven via the controller — file_picker has no test '
      'harness here)', (tester) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeImportCapabilities());
    when(
      () => repository.importSpreadsheet(
        any(),
        'closet.csv',
        mapping: {'Name': 'name', 'Price': 'price'},
        hasHeader: true,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeSpreadsheetResult(
        importSourceId: 'src-9',
        items: [
          WardrobeSpreadsheetImportedItem(
            profileId: 'p1',
            itemId: 'i1',
            name: 'Jacket',
          ),
        ],
        errors: [
          WardrobeSpreadsheetRowError(
            row: 3,
            column: 'price',
            reason: 'not an integer',
          ),
        ],
        skippedRows: [3],
      ),
    );

    await pumpScreen(tester);
    await pickCsv(tester, 'Name,Price\nJacket,100\nCoat,abc\n');

    // Column title + its auto-mapped field ("Name" -> Name).
    expect(find.text('Name'), findsNWidgets(2));
    expect(find.text('2 rows to import'), findsOneWidget);
    expect(find.text('e.g. Jacket'), findsOneWidget);

    await tester.tap(find.text('Import items'));
    await tester.pumpAndSettle();

    expect(find.text('1 item imported'), findsOneWidget);
    expect(find.text('Jacket'), findsOneWidget);
    expect(find.text('1 row was skipped'), findsOneWidget);
    expect(find.text('1 row had a problem'), findsOneWidget);
    expect(find.text('Row 3, column Price'), findsOneWidget);
    expect(find.text('not an integer'), findsOneWidget);
  });

  testWidgets('spreadsheet import is blocked until a column maps to Name', (
    tester,
  ) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeImportCapabilities());

    await pumpScreen(tester);
    await pickCsv(tester, 'Title,Colour\nJacket,Red\n');

    expect(
      find.text('Map one column to Name. Every item needs a name.'),
      findsOneWidget,
    );
    final button = tester.widget<HButton>(
      find.widgetWithText(HButton, 'Import items'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('an invalid product link is caught inline before staging', (
    tester,
  ) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeImportCapabilities(url: true, barcode: true),
    );

    await pumpScreen(tester);
    await tester.tap(find.text('Product link'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'not a link');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(
      find.text('Enter a full web address starting with http:// or https://'),
      findsOneWidget,
    );
    verifyNever(
      () => repository.stageUrl(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('a too-short barcode is caught inline before staging', (
    tester,
  ) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeImportCapabilities(barcode: true));

    await pumpScreen(tester);
    await tester.tap(find.text('Barcode'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '123');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Enter 8 to 14 digits'), findsOneWidget);
    verifyNever(
      () => repository.stageBarcode(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('a server 422 on a bad EAN shows the barcode hint (WR57)', (
    tester,
  ) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeImportCapabilities(barcode: true));
    when(
      () => repository.stageBarcode(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const ValidationException(message: 'ean must be 8-14 digits'));

    await pumpScreen(tester);
    await tester.tap(find.text('Barcode'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '12345678');
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Enter 8 to 14 digits'), findsOneWidget);
  });

  testWidgets('Arabic RTL at 2x text on a 320 px phone: source picker and '
      'column mapping lay out without overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeImportCapabilities(
        paste: true,
        url: true,
        barcode: true,
      ),
    );

    await pumpScreen(tester, locale: const Locale('ar'), textScale: 2);
    expect(tester.takeException(), isNull);

    await pickCsv(tester, 'Purchase date,Brand\n2026-01-01,Zara\n');
    expect(tester.takeException(), isNull);
  });
}
