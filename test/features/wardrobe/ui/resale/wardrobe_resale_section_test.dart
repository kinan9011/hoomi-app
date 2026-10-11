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
    expect(find.textContaining('Asking price: 150.00 USD'), findsOneWidget);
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
          photoType: 'tag',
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

    expect(find.widgetWithText(FilterChip, 'front'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'tag'), findsNothing);
    expect(find.widgetWithText(FilterChip, 'detail'), findsNothing);
  });
}
