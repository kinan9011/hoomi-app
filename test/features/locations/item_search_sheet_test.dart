import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/item_search_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

ItemSummary _item(String id, String name) => ItemSummary(
  id: id,
  assetId: 'A-$id',
  name: name,
  quantity: 1,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

class _Items extends ItemsRepository {
  _Items(this.answer) : super(Dio());

  Future<ItemsPage> Function(ItemsQuery query) answer;
  final List<ItemsQuery> queries = [];

  @override
  Future<ItemsPage> fetchItems(ItemsQuery query, {CancelToken? cancelToken}) {
    queries.add(query);
    return answer(query);
  }
}

Future<ItemTreeNode?> Function() _open(WidgetTester tester, _Items repo) {
  ItemTreeNode? picked;
  var done = false;
  return () async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [itemsRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  picked = await showItemSearchSheet(
                    context,
                    locationId: 'loc-1',
                  );
                  done = true;
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return done ? picked : null;
  };
}

void main() {
  testWidgets('lists items of the location and returns the tapped one', (
    tester,
  ) async {
    final repo = _Items(
      (_) async => ItemsPage(total: 1, items: [_item('i1', 'Drill')]),
    );
    await _open(tester, repo)();
    expect(repo.queries.single.locationIds, ['loc-1']);
    await tester.tap(find.text('Drill'));
    await tester.pumpAndSettle();
    expect(find.text('Drill'), findsNothing);
  });

  testWidgets('empty location shows a dedicated message', (tester) async {
    await _open(tester, _Items((_) async => const ItemsPage()))();
    expect(find.text('This location has no items yet.'), findsOneWidget);
  });

  testWidgets('errors show a retry instead of an empty list', (tester) async {
    var fail = true;
    final repo = _Items((_) async {
      if (fail) throw const NetworkException(message: 'offline');
      return ItemsPage(total: 1, items: [_item('i1', 'Drill')]);
    });
    await _open(tester, repo)();
    expect(find.textContaining("Couldn't load items"), findsOneWidget);
    fail = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Drill'), findsOneWidget);
  });

  testWidgets('typing is debounced and stale answers are ignored', (
    tester,
  ) async {
    final slow = Completer<ItemsPage>();
    final repo = _Items((q) {
      if (q.search == 'dr') return slow.future;
      return Future.value(
        ItemsPage(total: 1, items: [_item('x', 'Result ${q.search}')]),
      );
    });
    await _open(tester, repo)();
    await tester.enterText(find.byType(TextField), 'd');
    await tester.enterText(find.byType(TextField), 'dr');
    await tester.pump(const Duration(milliseconds: 450));
    await tester.enterText(find.byType(TextField), 'drill');
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();
    // 'd' never fired (debounced); 'dr' answered after 'drill'.
    expect(repo.queries.map((q) => q.search), ['', 'dr', 'drill']);
    slow.complete(ItemsPage(total: 1, items: [_item('s', 'Stale')]));
    await tester.pumpAndSettle();
    expect(find.text('Result drill'), findsOneWidget);
    expect(find.text('Stale'), findsNothing);
  });
}
