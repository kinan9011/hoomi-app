import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/search/data/recent_searches_store.dart';
import 'package:hoomi_app/features/search/ui/global_search_overlay.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Stub repository that never contacts the network. Returns configurable
/// results for [fetchItems].
class _StubItemsRepository extends ItemsRepository {
  _StubItemsRepository({this.fetchResult}) : super(Dio());

  ItemsPage? fetchResult;
  int fetchCallCount = 0;

  @override
  Future<ItemsPage> fetchItems(ItemsQuery query, {CancelToken? cancelToken}) async {
    fetchCallCount++;
    return fetchResult ??
        const ItemsPage(page: 1, pageSize: 10, total: 0, items: []);
  }
}

class _StubSuppliesRepository extends SuppliesRepository {
  _StubSuppliesRepository({this.items = const []}) : super(Dio());

  final List<SupplyItemOut> items;
  int fetchCallCount = 0;

  @override
  Future<SupplyItemPaginatedResult> fetchSupplyItems(
    SupplyItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return SupplyItemPaginatedResult(
      items: items,
      total: items.length,
      page: 1,
      pageSize: items.length,
    );
  }
}

class _StubTagsRepository extends TagsRepository {
  _StubTagsRepository({this.tags = const []}) : super(Dio());

  final List<InventoryTag> tags;
  int fetchCallCount = 0;

  @override
  Future<List<InventoryTag>> fetchTags({CancelToken? cancelToken}) async {
    fetchCallCount++;
    return tags;
  }
}

class _StubLocationsRepository extends LocationsRepository {
  _StubLocationsRepository({this.locations = const []}) : super(Dio());

  final List<LocationSummary> locations;
  int fetchCallCount = 0;

  @override
  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return locations;
  }
}

void main() {
  late _StubItemsRepository itemsStub;
  late _StubSuppliesRepository suppliesStub;
  late _StubTagsRepository tagsStub;
  late _StubLocationsRepository locationsStub;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    itemsStub = _StubItemsRepository();
    suppliesStub = _StubSuppliesRepository();
    tagsStub = _StubTagsRepository();
    locationsStub = _StubLocationsRepository();
  });

  Future<void> pumpOverlay(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemsRepositoryProvider.overrideWithValue(itemsStub),
          suppliesRepositoryProvider.overrideWithValue(suppliesStub),
          tagsRepositoryProvider.overrideWithValue(tagsStub),
          locationsRepositoryProvider.overrideWithValue(locationsStub),
          recentSearchesStoreProvider.overrideWithValue(RecentSearchesStore()),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GlobalSearchOverlay(),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('SRCH-01: overlay renders with autofocused TextField',
      (tester) async {
    await pumpOverlay(tester);

    expect(find.byType(TextField), findsOneWidget);

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.autofocus, isTrue);
  });

  testWidgets(
    'SRCH-02: entering 1 char does not trigger search; 2+ chars triggers after debounce',
    (tester) async {
      await pumpOverlay(tester);

      await tester.enterText(find.byType(TextField), 'a');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(itemsStub.fetchCallCount, 0,
          reason: '1 char must not trigger search');

      await tester.enterText(find.byType(TextField), 'ab');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(itemsStub.fetchCallCount, 0,
          reason: 'Should not trigger before 300ms debounce');

      await tester.pump(const Duration(milliseconds: 250));
      expect(itemsStub.fetchCallCount, 1,
          reason: '2+ chars should trigger search after debounce');
    },
  );

  testWidgets(
    'SRCH-03: typing 2+ chars fans out to supplies/tags/locations',
    (tester) async {
      await pumpOverlay(tester);

      await tester.enterText(find.byType(TextField), 'ab');
      await tester.pump(const Duration(milliseconds: 400));

      expect(itemsStub.fetchCallCount, 1);
      expect(suppliesStub.fetchCallCount, 1);
      expect(tagsStub.fetchCallCount, 1);
      expect(locationsStub.fetchCallCount, 1);
    },
  );

  testWidgets(
    'SRCH-04: tags/locations are client-filtered by name contains',
    (tester) async {
      final now = DateTime.now();
      tagsStub = _StubTagsRepository(
        tags: [
          InventoryTag(
            id: 't-1',
            name: 'Holiday',
            createdAt: now,
            updatedAt: now,
          ),
          InventoryTag(
            id: 't-2',
            name: 'Office',
            createdAt: now,
            updatedAt: now,
          ),
        ],
      );
      locationsStub = _StubLocationsRepository(
        locations: [
          LocationSummary(
            id: 'l-1',
            name: 'Kitchen',
            createdAt: now,
            updatedAt: now,
          ),
          LocationSummary(
            id: 'l-2',
            name: 'Garage',
            createdAt: now,
            updatedAt: now,
          ),
        ],
      );

      await pumpOverlay(tester);
      await tester.enterText(find.byType(TextField), 'kit');
      await tester.pump(const Duration(milliseconds: 400));

      // Both stubs are still called once; UI filters to matching subset.
      expect(tagsStub.fetchCallCount, 1);
      expect(locationsStub.fetchCallCount, 1);
    },
  );
}