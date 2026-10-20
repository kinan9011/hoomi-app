// Widget tests for the wishlist detail flows fixed in the audit: localized
// labels and money, logging a price in the item's own currency, the
// "Mark as bought" picker flow, the fulfilled state (no edit), not-found,
// and layout at 320 px in Arabic with 2x text in dark mode.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_wishlist_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/wardrobe_wishlist_detail_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockWishlistRepository extends Mock
    implements WardrobeWishlistRepository {}

class _MockItemsRepository extends Mock implements WardrobeItemsRepository {}

const _owner = WardrobeCapabilities(
  canRead: true,
  canManageItems: true,
  canManageLifecycle: true,
  canManagePlanning: true,
  canManageSharing: true,
  canManageAI: true,
);

WardrobeWishlistItem _item({DateTime? fulfilledAt}) => WardrobeWishlistItem(
  id: 'w-1',
  groupId: 'g-1',
  product: 'Trench coat',
  desiredSize: 'M',
  desiredColour: 'Beige',
  targetPriceMinor: 19990,
  currency: 'GBP',
  priority: WardrobeWishlistPriority.high,
  availability: WardrobeWishlistAvailability.backorder,
  fulfilledAt: fulfilledAt,
  sourceFulfillmentItemId: fulfilledAt == null ? null : 'item-1',
  createdAt: DateTime.utc(2026, 5, 1),
  updatedAt: DateTime.utc(2026, 5, 1),
);

WardrobePriceEvent _event(String id, int minor, DateTime at) =>
    WardrobePriceEvent(
      id: id,
      wishlistItemId: 'w-1',
      priceMinor: minor,
      currency: 'GBP',
      source: 'manual_log',
      observedAt: at,
    );

void main() {
  late _MockWishlistRepository repo;
  late _MockItemsRepository items;

  setUpAll(() {
    registerFallbackValue(
      const WardrobeAddPriceEventRequest(
        priceMinor: 1,
        currency: 'EUR',
        source: 'x',
      ),
    );
    registerFallbackValue(
      const WardrobeWishlistFulfillRequest(sourceItemId: 'x'),
    );
  });

  setUp(() {
    repo = _MockWishlistRepository();
    items = _MockItemsRepository();
    when(
      () => items.fetchItems(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        WardrobeItem(
          id: 'item-1',
          groupId: 'g-1',
          name: 'Beige trench',
          attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
        ),
      ],
    );
    when(
      () => repo.fetchAdvice('w-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeWishlistAdviceResponse());
  });

  void stub(
    WardrobeWishlistItem item, {
    List<WardrobePriceEvent> log = const [],
    List<WardrobeRuleFinding> advice = const [],
  }) {
    when(
      () =>
          repo.fetchWishlistItem('w-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobeWishlistDetailResponse(
        item: item,
        priceLog: log,
        advice: advice,
      ),
    );
  }

  Future<void> pump(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    Size size = const Size(800, 1800),
    double textScale = 1,
    bool dark = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final brightness = dark ? Brightness.dark : Brightness.light;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeWishlistRepositoryProvider.overrideWithValue(repo),
          wardrobeItemsRepositoryProvider.overrideWithValue(items),
          wardrobeCapabilitiesProvider.overrideWithValue(_owner),
        ],
        child: MaterialApp(
          theme: (dark ? ThemeData.dark() : ThemeData.light()).copyWith(
            extensions: [HoomiColors.forHue(340, brightness)],
          ),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const WardrobeWishlistDetailScreen(wishlistItemId: 'w-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('labels, enums and money are localized (German)', (tester) async {
    stub(
      _item(),
      advice: const [
        WardrobeRuleFinding(
          severity: 'warning',
          code: 'own_similar',
          params: {'count': 2},
          subjectSummary: 'You already own similar items',
          explanation:
              'You already own 2 item(s) that match this wishlist entry. '
              'Consider whether you really need a third copy.',
        ),
      ],
    );
    await pump(tester, locale: const Locale('de'));

    expect(find.text('Priorität: Hoch'), findsOneWidget);
    expect(find.textContaining('199,90'), findsOneWidget);
    expect(find.text('Gewünschte Größe'), findsOneWidget);
    expect(find.text('Rückstand'), findsOneWidget);
    expect(find.text('Du besitzt bereits ähnliche Teile'), findsOneWidget);
    expect(
      find.textContaining('2 Teile in deinem Besitz passen'),
      findsOneWidget,
    );
    expect(find.textContaining('priority'), findsNothing);
    expect(find.textContaining('Size:'), findsNothing);
  });

  testWidgets('logging a price uses the item currency and cents', (
    tester,
  ) async {
    stub(_item(), log: [_event('pe-1', 21000, DateTime.utc(2026, 5, 1))]);
    when(
      () => repo.addPriceEvent(
        'w-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _event('pe-2', 1250, DateTime.utc(2026, 5, 9)));
    await pump(tester);

    expect(find.text('Logged manually'), findsNothing);
    expect(find.textContaining('Logged manually'), findsOneWidget);

    await tester.tap(find.text('Log price observation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid price, e.g. 49.90'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, '12,50');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => repo.addPriceEvent(
                'w-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeAddPriceEventRequest;
    expect(request.priceMinor, 1250);
    expect(request.currency, 'GBP');
    expect(request.source, 'manual_log');
    expect(find.text('Price logged'), findsOneWidget);
    expect(
      find.text('The latest price is at or below your target.'),
      findsOneWidget,
    );
  });

  testWidgets('Mark as bought links the picked wardrobe item', (tester) async {
    stub(_item());
    when(
      () => repo.markFulfilled(
        'w-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _item(fulfilledAt: DateTime.utc(2026, 6, 1)));
    await pump(tester);

    await tester.tap(find.text('Mark Fulfilled'));
    await tester.pumpAndSettle();
    expect(find.text('Which item did you buy?'), findsOneWidget);
    await tester.tap(find.text('Beige trench'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => repo.markFulfilled(
                'w-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeWishlistFulfillRequest;
    expect(request.sourceItemId, 'item-1');
    expect(find.text('Marked as bought'), findsOneWidget);
    expect(find.text('Bought on Jun 1, 2026'), findsOneWidget);
    expect(find.text('Mark Fulfilled'), findsNothing);
    expect(find.byTooltip('Edit Wishlist Item'), findsNothing);
  });

  testWidgets('an unknown item shows a not-found state with an app bar', (
    tester,
  ) async {
    when(
      () =>
          repo.fetchWishlistItem('w-1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NotFoundException(message: 'gone'));
    await pump(tester);

    expect(find.text('Wishlist item not found'), findsOneWidget);
    expect(find.byType(GlassTopBar), findsOneWidget);
  });

  testWidgets('fits 320 px in Arabic with 2x text in dark mode', (
    tester,
  ) async {
    stub(
      _item(),
      log: [
        _event('pe-1', 21000, DateTime.utc(2026, 5, 1)),
        _event('pe-2', 18000, DateTime.utc(2026, 5, 20)),
      ],
      advice: const [
        WardrobeRuleFinding(
          severity: 'warning',
          subjectSummary: 'No compatible shoes',
          explanation: 'x',
        ),
      ],
    );
    await pump(
      tester,
      locale: const Locale('ar'),
      size: const Size(320, 1000),
      textScale: 2,
      dark: true,
    );

    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
