// Widget tests for WardrobeWishlistScreen.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_wishlist_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/wardrobe_wishlist_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockWishlistRepository extends Mock
    implements WardrobeWishlistRepository {}

void main() {
  late _MockWishlistRepository repository;

  setUp(() {
    repository = _MockWishlistRepository();
  });

  Future<void> pumpScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1400);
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
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobeWishlistScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders empty state when wishlist is empty', (tester) async {
    when(
      () => repository.fetchWishlist(
        includeFulfilled: any(named: 'includeFulfilled'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeWishlistListResponse(items: []));

    await pumpScreen(tester);

    expect(find.text('Wishlist is empty'), findsOneWidget);
    expect(find.byIcon(Icons.add_rounded), findsWidgets);
  });

  testWidgets('renders wishlist cards with priority and target price', (
    tester,
  ) async {
    when(
      () => repository.fetchWishlist(
        includeFulfilled: any(named: 'includeFulfilled'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeWishlistListResponse(
        items: [
          WardrobeWishlistItem(
            id: 'wish-1',
            groupId: 'group-1',
            product: 'Italian Wool Overcoat',
            targetPriceMinor: 25000,
            currency: 'EUR',
            priority: WardrobeWishlistPriority.high,
            createdAt: DateTime.utc(2026, 5, 1),
            updatedAt: DateTime.utc(2026, 5, 1),
          ),
        ],
      ),
    );

    await pumpScreen(tester);

    expect(find.text('Italian Wool Overcoat'), findsOneWidget);
    expect(find.text('High priority'), findsOneWidget);
    expect(find.text('€250.00'), findsOneWidget);
  });
}
