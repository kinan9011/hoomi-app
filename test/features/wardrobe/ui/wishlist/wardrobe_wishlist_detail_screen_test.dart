// Widget tests for the Wave 5 wishlist detail additions: the price-history
// chart appears once there are >=2 observations, and advice findings render
// with a severity icon (exercising the item-0 snake_case parsing fix too).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_wishlist_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/wardrobe_wishlist_detail_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/widgets/wardrobe_wishlist_price_chart.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockWishlistRepository extends Mock
    implements WardrobeWishlistRepository {}

WardrobeWishlistItem _item({int targetPriceMinor = 0}) => WardrobeWishlistItem(
  id: 'w-1',
  groupId: 'g-1',
  product: 'Overcoat',
  targetPriceMinor: targetPriceMinor,
  createdAt: DateTime.utc(2026, 5, 1),
  updatedAt: DateTime.utc(2026, 5, 1),
);

WardrobePriceEvent _event(String id, int priceMinor, DateTime observedAt) =>
    WardrobePriceEvent(
      id: id,
      wishlistItemId: 'w-1',
      priceMinor: priceMinor,
      currency: 'EUR',
      source: 'manual',
      observedAt: observedAt,
    );

void main() {
  late _MockWishlistRepository repository;

  setUp(() {
    repository = _MockWishlistRepository();
  });

  Future<void> pumpScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeWishlistRepositoryProvider.overrideWithValue(repository),
          wardrobeCapabilitiesProvider.overrideWithValue(
            const WardrobeCapabilities(
              canRead: true,
              canManageItems: true,
              canManageLifecycle: true,
              canManagePlanning: true,
              canManageSharing: true,
              canManageAI: true,
            ),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobeWishlistDetailScreen(wishlistItemId: 'w-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the chart is hidden with fewer than 2 price observations', (
    tester,
  ) async {
    when(
      () => repository.fetchWishlistItem(
        'w-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeWishlistDetailResponse(
        item: _item(),
        priceLog: [_event('pe-1', 12000, DateTime.utc(2026, 5, 1))],
        advice: const [],
      ),
    );

    await pumpScreen(tester);

    expect(find.byType(WardrobeWishlistPriceChart), findsNothing);
  });

  testWidgets('the chart renders with 2+ price observations', (tester) async {
    when(
      () => repository.fetchWishlistItem(
        'w-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeWishlistDetailResponse(
        item: _item(targetPriceMinor: 10000),
        priceLog: [
          _event('pe-1', 12000, DateTime.utc(2026, 5, 1)),
          _event('pe-2', 9000, DateTime.utc(2026, 5, 10)),
        ],
        advice: const [],
      ),
    );

    await pumpScreen(tester);

    expect(find.byType(WardrobeWishlistPriceChart), findsOneWidget);
  });

  testWidgets('a block-severity advice finding renders an error icon', (
    tester,
  ) async {
    when(
      () => repository.fetchWishlistItem(
        'w-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeWishlistDetailResponse(
        item: _item(),
        priceLog: const [],
        advice: const [
          WardrobeRuleFinding(
            severity: 'block',
            subjectSummary: 'Over budget',
            explanation: 'Exceeds monthly cap',
          ),
        ],
      ),
    );

    await pumpScreen(tester);

    expect(find.text('Over budget'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
  });
}
