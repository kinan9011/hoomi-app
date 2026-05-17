import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/search/data/recent_searches_store.dart';
import 'package:hoomi_app/features/search/ui/global_search_overlay.dart';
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
  Future<ItemsPage> fetchItems(ItemsQuery query) async {
    fetchCallCount++;
    return fetchResult ??
        const ItemsPage(page: 1, pageSize: 10, total: 0, items: []);
  }
}

void main() {
  late _StubItemsRepository stubRepo;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    stubRepo = _StubItemsRepository();
  });

  Future<void> pumpOverlay(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemsRepositoryProvider.overrideWithValue(stubRepo),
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

    // Verify the search TextField is present.
    expect(find.byType(TextField), findsOneWidget);

    // The TextField should have autofocus enabled.
    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.autofocus, isTrue);
  });

  testWidgets(
    'SRCH-02: entering 1 char does not trigger search; 2+ chars triggers after debounce',
    (tester) async {
      await pumpOverlay(tester);

      // Type a single character — should NOT trigger search.
      await tester.enterText(find.byType(TextField), 'a');
      await tester.pump();

      // Wait well beyond the debounce interval.
      await tester.pump(const Duration(milliseconds: 400));
      expect(stubRepo.fetchCallCount, 0,
          reason: '1 char must not trigger search');

      // Type a second character — should trigger after debounce.
      await tester.enterText(find.byType(TextField), 'ab');
      await tester.pump();

      // Before debounce — still no call.
      await tester.pump(const Duration(milliseconds: 100));
      expect(stubRepo.fetchCallCount, 0,
          reason: 'Should not trigger before 300ms debounce');

      // After debounce — call should fire.
      await tester.pump(const Duration(milliseconds: 250));
      expect(stubRepo.fetchCallCount, 1,
          reason: '2+ chars should trigger search after debounce');
    },
  );
}
