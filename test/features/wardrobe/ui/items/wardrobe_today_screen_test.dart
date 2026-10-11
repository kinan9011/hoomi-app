// Widget tests for the "at the closet" Today loop (Wave 5): owner-only
// one-tap wear/laundry actions layered onto the Phase 3 read-only list.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_today_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

const _blazer = WardrobeTodayItem(
  profileId: 'p1',
  itemId: 'item-1',
  name: 'Navy blazer',
  timesWorn: 12,
);

void main() {
  setUpAll(() {
    registerFallbackValue(const WardrobeWearRequest());
    registerFallbackValue(
      const WardrobeMoveRequest(pseudoLocation: 'laundry_basket'),
    );
  });

  late _MockWardrobeItemsRepository repository;

  setUp(() {
    repository = _MockWardrobeItemsRepository();
    when(
      () => repository.fetchToday(),
    ).thenAnswer((_) async => const WardrobeTodayResponse(items: [_blazer]));
  });

  Future<void> pumpToday(WidgetTester tester, {bool canManage = true}) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeItemsRepositoryProvider.overrideWithValue(repository),
          wardrobeCapabilitiesProvider.overrideWithValue(
            WardrobeCapabilities(
              canRead: true,
              canManageItems: canManage,
              canManageLifecycle: canManage,
              canManagePlanning: canManage,
              canManageSharing: false,
              canManageAI: false,
            ),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobeTodayScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('owner sees the wear/laundry/photo actions', (tester) async {
    await pumpToday(tester);

    expect(find.byIcon(Icons.checkroom), findsOneWidget);
    expect(find.byIcon(Icons.local_laundry_service_outlined), findsOneWidget);
    expect(find.byIcon(Icons.camera_alt_outlined), findsOneWidget);
  });

  testWidgets('a member sees no action buttons', (tester) async {
    await pumpToday(tester, canManage: false);

    expect(find.byIcon(Icons.checkroom), findsNothing);
    expect(find.byIcon(Icons.local_laundry_service_outlined), findsNothing);
    expect(find.byIcon(Icons.camera_alt_outlined), findsNothing);
  });

  testWidgets('tapping "Wore it" logs wear and shows the logged badge', (
    tester,
  ) async {
    when(
      () => repository.logWear(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeLogWearResult.fromJson({
        'id': 'wear-1',
        'wardrobe_profile_id': 'p1',
        'worn_on': '2026-09-28T00:00:00Z',
        'kind': 'active',
      }),
    );

    await pumpToday(tester);
    await tester.tap(find.byIcon(Icons.checkroom));
    await tester.pumpAndSettle();

    verify(
      () => repository.logWear(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.text('Wear logged'), findsOneWidget);
  });

  testWidgets('tapping "To laundry" sends the laundry_basket pseudo-location', (
    tester,
  ) async {
    when(
      () => repository.moveItem(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeLocationCurrent(
        wardrobeProfileId: 'p1',
        pseudoLocation: 'laundry_basket',
      ),
    );

    await pumpToday(tester);
    await tester.tap(find.byIcon(Icons.local_laundry_service_outlined));
    await tester.pumpAndSettle();

    final sent =
        verify(
              () => repository.moveItem(
                'item-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeMoveRequest;
    expect(sent.pseudoLocation, 'laundry_basket');
    expect(find.text('Location updated'), findsOneWidget);
  });

  testWidgets('the lifetime worn count replaces the old "times today" label', (
    tester,
  ) async {
    await pumpToday(tester);

    expect(find.text('Worn 12 times'), findsOneWidget);
  });
}
