// Widget tests for the Wave 5 style profile card: empty state, populated
// state (top categories/colors + unused counts), and the recompute action.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/reports/widgets/wardrobe_style_profile_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

void main() {
  late _MockWardrobeItemsRepository repository;

  setUp(() {
    repository = _MockWardrobeItemsRepository();
  });

  Future<void> pumpCard(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeItemsRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: WardrobeStyleProfileCard()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the empty state when no profile has been computed', (
    tester,
  ) async {
    when(
      () =>
          repository.fetchStyleProfile(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeStyleProfileResponse(empty: true));

    await pumpCard(tester);

    expect(find.textContaining('No style profile yet'), findsOneWidget);
  });

  testWidgets('shows top categories/colors and unused counts when populated', (
    tester,
  ) async {
    when(
      () =>
          repository.fetchStyleProfile(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeStyleProfileResponse(
        profile: {
          'counts': {
            'by_category': {'outerwear': 5, 'shoes': 2},
            'by_color': {'navy': 4},
          },
        },
        empty: false,
        display: WardrobeStyleProfileDisplay(
          totalItems: 42,
          unused30d: [
            WardrobeStyleProfileUnusedItem(itemId: 'i1', name: 'Blazer'),
          ],
        ),
      ),
    );

    await pumpCard(tester);

    expect(find.text('42 items tracked'), findsOneWidget);
    expect(find.textContaining('Outerwear (5)'), findsOneWidget);
    expect(find.textContaining('Navy (4)'), findsOneWidget);
    expect(find.text('1 item unworn in 30 days'), findsOneWidget);
  });

  testWidgets(
    'tapping Recompute calls the recompute endpoint and refreshes the card',
    (tester) async {
      when(
        () => repository.fetchStyleProfile(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeStyleProfileResponse(empty: true),
      );
      when(
        () => repository.recomputeStyleProfile(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeStyleProfileResponse(
          empty: false,
          display: WardrobeStyleProfileDisplay(totalItems: 5),
        ),
      );

      await pumpCard(tester);
      expect(find.text('Recompute'), findsOneWidget);

      await tester.tap(find.text('Recompute'));
      await tester.pumpAndSettle();

      verify(
        () => repository.recomputeStyleProfile(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(find.text('5 items tracked'), findsOneWidget);
    },
  );
}
