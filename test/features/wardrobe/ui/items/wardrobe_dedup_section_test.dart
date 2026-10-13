// Widget tests for WardrobeDedupSection.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_dedup_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_dedup_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDedupRepository extends Mock implements WardrobeDedupRepository {}

void main() {
  late _MockDedupRepository repository;

  setUpAll(() {
    registerFallbackValue(const WardrobeDedupCompareRequest(itemId: 'item-1'));
    registerFallbackValue(
      const WardrobeDedupDismissRequest(
        sourceItemId: 'item-1',
        candidateItemId: 'item-2',
      ),
    );
  });

  setUp(() {
    repository = _MockDedupRepository();
  });

  Future<void> pumpSection(WidgetTester tester, {bool isOwner = true}) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeDedupRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: WardrobeDedupSection(itemId: 'item-1', isOwner: isOwner),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders check duplicates action button', (tester) async {
    await pumpSection(tester);

    expect(find.text('Duplicate & similarity check'), findsOneWidget);
    expect(find.text('Check duplicates'), findsOneWidget);
  });

  testWidgets('clicking check duplicates finds matches and allows dismissal', (
    tester,
  ) async {
    when(
      () => repository.compare(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        WardrobeDedupMatch(
          candidateId: 'item-2',
          candidateName: 'Silk Shirt Duplicate',
          signalKind: WardrobeDedupSignalKind.exact,
          detectedAt: DateTime.utc(2026, 5, 1),
        ),
      ],
    );
    when(
      () => repository.dismiss(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => true);

    await pumpSection(tester);

    await tester.enterText(
      find.byKey(const ValueKey('wardrobeDedupBarcode')),
      ' 4006381333931 ',
    );
    await tester.tap(find.text('Check duplicates'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => repository.compare(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeDedupCompareRequest;
    expect(request.itemId, 'item-1');
    expect(request.barcode, '4006381333931');
    expect(request.productCode, '');
    expect(request.url, '');

    expect(find.textContaining('Silk Shirt Duplicate'), findsOneWidget);
    expect(find.text('Exact match'), findsOneWidget);
    expect(find.text('Dismiss match'), findsOneWidget);

    await tester.tap(find.text('Dismiss match'));
    await tester.pumpAndSettle();

    expect(find.text('Dismissed'), findsOneWidget);
  });

  testWidgets('a compare failure shows the error banner, never "no matches"', (
    tester,
  ) async {
    when(
      () => repository.compare(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));

    await pumpSection(tester);

    await tester.enterText(
      find.byKey(const ValueKey('wardrobeDedupBarcode')),
      '123',
    );
    await tester.tap(find.text('Check duplicates'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't check for duplicates"), findsOneWidget);
    expect(find.text('No duplicate items found'), findsNothing);
  });

  testWidgets('checking with every field empty still calls compare, so the '
      'backend uses the item\'s own keys (WR12)', (tester) async {
    when(
      () => repository.compare(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);
    await pumpSection(tester);

    await tester.tap(find.text('Check duplicates'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => repository.compare(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeDedupCompareRequest;
    expect(request.barcode, isEmpty);
    expect(request.productCode, isEmpty);
    expect(request.url, isEmpty);
    expect(find.text('No duplicate items found'), findsOneWidget);
  });

  testWidgets('a member sees neither the settings action nor dismiss', (
    tester,
  ) async {
    when(
      () => repository.compare(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        WardrobeDedupMatch(
          candidateId: 'item-2',
          candidateName: 'Twin',
          detectedAt: DateTime.utc(2026, 5, 1),
        ),
      ],
    );

    await pumpSection(tester, isOwner: false);
    expect(find.byTooltip('Duplicate detection settings'), findsNothing);

    await tester.enterText(
      find.byKey(const ValueKey('wardrobeDedupBarcode')),
      '123',
    );
    await tester.tap(find.text('Check duplicates'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Twin'), findsOneWidget);
    expect(find.text('Dismiss match'), findsNothing);
  });

  testWidgets('owners can open the duplicate detection settings', (
    tester,
  ) async {
    when(
      () => repository.fetchFlagStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeDedupFlagStatus());

    await pumpSection(tester);
    await tester.tap(find.byTooltip('Duplicate detection settings'));
    await tester.pumpAndSettle();

    expect(find.text('Enable perceptual similarity matching'), findsOneWidget);
  });
}
