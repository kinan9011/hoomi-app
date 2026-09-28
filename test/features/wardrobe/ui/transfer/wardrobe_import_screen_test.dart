// Widget tests for WardrobeImportScreen (Wave 6): source visibility per
// capability, staging into a preview, apply navigation with a prefill
// extra, and discard.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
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

  Future<void> pumpScreen(WidgetTester tester) async {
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

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeTransferRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp.router(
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
        email: true, // model forces this false regardless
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

    expect(find.text('name'), findsOneWidget);
    expect(find.text('Wool coat'), findsOneWidget);
    final checkbox = tester.widget<CheckboxListTile>(
      find.byType(CheckboxListTile),
    );
    expect(checkbox.value, isTrue);
    verifyNever(
      () => repository.apply(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets(
    'apply navigates to the edit route with the accepted-field prefill',
    (tester) async {
      when(
        () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const WardrobeImportCapabilities(paste: true));
      when(
        () => repository.stagePaste(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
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
      expect(capturedExtra, {'name': 'Wool coat'});
    },
  );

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

  testWidgets('spreadsheet mapping upload shows the result summary '
      '(driven via the controller — file_picker has no test harness here)', (
    tester,
  ) async {
    when(
      () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeImportCapabilities());
    when(
      () => repository.importSpreadsheet(
        any(),
        'closet.csv',
        mapping: {'Name': 'name'},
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
      ),
    );

    await pumpScreen(tester);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(WardrobeImportScreen)),
    );
    container
        .read(wardrobeImportControllerProvider.notifier)
        .pickSpreadsheet(
          bytes: const [1, 2, 3],
          filename: 'closet.csv',
          columns: const ['Name'],
          hasHeader: true,
        );
    await tester.pumpAndSettle();

    expect(find.text('Name'), findsOneWidget);

    await tester.tap(find.text('Import 1 column'));
    await tester.pumpAndSettle();

    expect(find.text('1 item imported'), findsOneWidget);
    expect(find.text('Jacket'), findsOneWidget);
  });
}
