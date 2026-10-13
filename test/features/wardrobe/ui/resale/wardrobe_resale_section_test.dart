// Widget tests for WardrobeResaleSection.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_resale_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/resale/widgets/wardrobe_resale_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockResaleRepository extends Mock implements WardrobeResaleRepository {}

void main() {
  late _MockResaleRepository repository;

  setUpAll(() {
    registerFallbackValue(
      const WardrobeResaleCreateListingRequest(
        title: 'x',
        initialAskingPriceMinor: 1,
      ),
    );
    registerFallbackValue(
      const WardrobeResaleMarkSoldRequest(salePriceMinor: 1),
    );
  });

  setUp(() {
    repository = _MockResaleRepository();
  });

  Future<void> pumpSection(
    WidgetTester tester, {
    bool isOwner = true,
    List<WardrobePhoto> photos = const [],
  }) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeResaleRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: WardrobeResaleSection(
                itemId: 'item-1',
                isOwner: isOwner,
                photos: photos,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows create listing button when no listing exists', (
    tester,
  ) async {
    when(
      () => repository.fetchListing(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeResaleGetListingResponse(listing: null),
    );

    await pumpSection(tester);

    expect(find.text('Create resale listing'), findsOneWidget);
  });

  testWidgets('shows listing details, asking price, and actions when listed', (
    tester,
  ) async {
    when(
      () => repository.fetchListing(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeResaleGetListingResponse(
        listing: WardrobeResaleListing(
          id: 'resale-1',
          itemId: 'item-1',
          groupId: 'group-1',
          title: 'Designer Trench',
          platform: 'ebay',
          status: 'listed',
          initialAskingPriceMinor: 15000,
          currentAskingPriceMinor: 15000,
          currency: 'USD',
          createdAt: DateTime.utc(2026, 5, 1),
          updatedAt: DateTime.utc(2026, 5, 1),
        ),
        priceHistory: const [],
      ),
    );

    await pumpSection(tester);

    expect(find.text('Designer Trench'), findsOneWidget);
    expect(find.text('Asking price'), findsOneWidget);
    expect(find.text('\$150.00'), findsOneWidget);
    expect(find.text('eBay'), findsWidgets);
    expect(find.text('Listed'), findsOneWidget);
    expect(find.text('Mark as sold'), findsOneWidget);
  });

  WardrobeResaleGetListingResponse listedResponse() =>
      WardrobeResaleGetListingResponse(
        listing: WardrobeResaleListing(
          id: 'resale-1',
          itemId: 'item-1',
          groupId: 'group-1',
          title: 'Designer Trench',
          platform: 'ebay',
          status: 'listed',
          initialAskingPriceMinor: 15000,
          currentAskingPriceMinor: 15000,
          currency: 'USD',
          createdAt: DateTime.utc(2026, 5, 1),
          updatedAt: DateTime.utc(2026, 5, 1),
        ),
        priceHistory: const [],
      );

  testWidgets('an owner sees the export package action when listed', (
    tester,
  ) async {
    when(
      () => repository.fetchListing(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => listedResponse());

    await pumpSection(tester);

    expect(find.text('Export package'), findsOneWidget);
  });

  testWidgets('a member sees no export package action', (tester) async {
    when(
      () => repository.fetchListing(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => listedResponse());

    await pumpSection(tester, isOwner: false);

    expect(find.text('Export package'), findsNothing);
  });

  testWidgets('the export sheet offers only non-private, exportable photos', (
    tester,
  ) async {
    when(
      () => repository.fetchListing(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => listedResponse());

    await pumpSection(
      tester,
      photos: const [
        WardrobePhoto(id: 'photo-1', attachmentId: 'a-1', photoType: 'front'),
        WardrobePhoto(
          id: 'photo-2',
          attachmentId: 'a-2',
          photoType: 'label',
          private: true,
        ),
        WardrobePhoto(
          id: 'photo-3',
          attachmentId: 'a-3',
          photoType: 'detail',
          exportable: false,
        ),
      ],
    );

    await tester.tap(find.text('Export package'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(FilterChip, 'Front'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Label'), findsNothing);
    expect(find.widgetWithText(FilterChip, 'Detail'), findsNothing);
  });

  WardrobeResaleListing floorListing({String status = 'listed'}) =>
      WardrobeResaleListing(
        id: 'resale-1',
        itemId: 'item-1',
        groupId: 'group-1',
        title: 'Designer Trench',
        platform: 'vinted',
        status: status,
        initialAskingPriceMinor: 15000,
        currentAskingPriceMinor: 15000,
        minPriceMinor: 12000,
        currency: 'EUR',
        createdAt: DateTime.utc(2026, 5, 1),
        updatedAt: DateTime.utc(2026, 5, 1),
      );

  void stubListing(WardrobeResaleListing? listing) {
    when(
      () => repository.fetchListing(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => WardrobeResaleGetListingResponse(listing: listing),
    );
  }

  testWidgets('creating a listing validates and sends minor units', (
    tester,
  ) async {
    stubListing(null);
    when(
      () => repository.createListing(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => floorListing());

    await pumpSection(tester);
    await tester.tap(find.text('Create resale listing'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a title'), findsOneWidget);
    expect(find.text('Enter a price greater than zero'), findsOneWidget);
    verifyNever(
      () => repository.createListing(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );

    await tester.enterText(
      find.byKey(const ValueKey('wardrobeResaleTitle')),
      'Trench',
    );
    await tester.enterText(
      find.byKey(const ValueKey('wardrobeResaleAskingPrice')),
      '49,90',
    );
    await tester.enterText(
      find.byKey(const ValueKey('wardrobeResaleMinPrice')),
      '60',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(
      find.text("The minimum can't be higher than the asking price"),
      findsOneWidget,
    );

    await tester.enterText(
      find.byKey(const ValueKey('wardrobeResaleMinPrice')),
      '35',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => repository.createListing(
                'item-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeResaleCreateListingRequest;
    expect(request.title, 'Trench');
    expect(request.initialAskingPriceMinor, 4990);
    expect(request.minPriceMinor, 3500);
    expect(request.platform, '');
    expect(find.text('Listing created'), findsOneWidget);
  });

  testWidgets('a below-floor sale asks for confirmation, then force-sells', (
    tester,
  ) async {
    stubListing(floorListing());
    var calls = 0;
    when(
      () => repository.markSold(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      calls++;
      final request =
          invocation.positionalArguments[1] as WardrobeResaleMarkSoldRequest;
      if (!request.forceSell) {
        return const WardrobeResaleMarkSoldResponse(
          warnings: [
            WardrobeResaleWarning(
              code: 'below_floor',
              message: 'below',
              netMinor: 10000,
              minMinor: 12000,
            ),
          ],
        );
      }
      return WardrobeResaleMarkSoldResponse(
        listing: floorListing(status: 'sold'),
      );
    });

    await pumpSection(tester);
    await tester.tap(find.text('Mark as sold'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('wardrobeResaleSalePrice')),
      '100',
    );
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.widgetWithText(FilledButton, 'Mark as sold'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sale is below minimum floor price'), findsOneWidget);
    expect(find.textContaining('€100.00'), findsOneWidget);

    await tester.tap(find.text('Force sell'));
    await tester.pumpAndSettle();

    expect(calls, 2);
    final forced =
        verify(
              () => repository.markSold(
                'item-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.last
            as WardrobeResaleMarkSoldRequest;
    expect(forced.forceSell, isTrue);
    expect(forced.salePriceMinor, 10000);
    expect(find.text('Marked as sold'), findsOneWidget);
  });

  testWidgets('delisting needs confirmation', (tester) async {
    stubListing(floorListing());
    when(
      () => repository.delist('item-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => floorListing(status: 'delisted'));

    await pumpSection(tester);
    await tester.tap(find.text('Delist'));
    await tester.pumpAndSettle();
    expect(find.text('Delist this item?'), findsOneWidget);
    verifyNever(
      () => repository.delist(any(), cancelToken: any(named: 'cancelToken')),
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Delist'));
    await tester.pumpAndSettle();
    verify(
      () => repository.delist('item-1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.text('Delisted'), findsOneWidget);
  });
}
