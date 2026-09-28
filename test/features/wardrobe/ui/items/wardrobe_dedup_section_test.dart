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

    await tester.tap(find.text('Check duplicates'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Silk Shirt Duplicate'), findsOneWidget);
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

    await tester.tap(find.text('Check duplicates'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't check for duplicates"), findsOneWidget);
    expect(find.text('No duplicate items found'), findsNothing);
  });
}
