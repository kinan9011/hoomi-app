import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_stores_controller.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_stores_screen.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_store_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

Widget _wrap(_MockRepo repo, {Locale? locale}) {
  return ProviderScope(
    overrides: [shoppingRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const ShoppingStoresScreen(showAppBar: true),
    ),
  );
}

void _stubStores(_MockRepo repo, Future<List<StoreOut>> Function() answer) {
  when(
    () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) => answer());
}

List<StoreOut> _stores(int count) => [
  for (var i = 0; i < count; i++)
    StoreOut(
      id: 's$i',
      name: 'Store ${String.fromCharCode(0x41 + count - 1 - i)}',
      address: i == 0 ? 'Main Street 1' : '',
    ),
];

void main() {
  late _MockRepo repo;

  setUp(() => repo = _MockRepo());

  testWidgets('shows a loading state with the app bar', (tester) async {
    final pending = Completer<List<StoreOut>>();
    _stubStores(repo, () => pending.future);

    await tester.pumpWidget(_wrap(repo));
    await tester.pump();

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.text('Loading stores…'), findsOneWidget);

    pending.complete(const []);
    await tester.pumpAndSettle();
  });

  testWidgets('empty state offers an add-store CTA', (tester) async {
    _stubStores(repo, () async => const []);

    await tester.pumpWidget(_wrap(repo));
    await tester.pumpAndSettle();

    expect(find.text('No stores saved'), findsOneWidget);
    expect(find.widgetWithText(HButton, 'Add store'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('error state retries', (tester) async {
    var calls = 0;
    _stubStores(repo, () async {
      calls++;
      if (calls == 1) throw const NetworkException(message: 'offline');
      return _stores(2);
    });

    await tester.pumpWidget(_wrap(repo));
    await tester.pumpAndSettle();

    expect(
      find.text('Could not load stores. Check your connection and try again.'),
      findsOneWidget,
    );
    expect(find.byType(GlassTopBar), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.byType(ShoppingStoreCard), findsNWidgets(2));
  });

  testWidgets('lists stores sorted by name with no search for short lists', (
    tester,
  ) async {
    _stubStores(repo, () async => _stores(3));

    await tester.pumpWidget(_wrap(repo));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsNothing);
    final names = tester
        .widgetList<ShoppingStoreCard>(find.byType(ShoppingStoreCard))
        .map((card) => card.store.name)
        .toList();
    expect(names, ['Store A', 'Store B', 'Store C']);
  });

  testWidgets('search filters by name or address and shows a no-match state', (
    tester,
  ) async {
    _stubStores(repo, () async => _stores(7));

    await tester.pumpWidget(_wrap(repo));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'main street');
    await tester.pumpAndSettle();
    expect(find.byType(ShoppingStoreCard), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.byType(ShoppingStoreCard), findsNothing);
    expect(find.text('No stores match "zzz"'), findsOneWidget);

    await tester.tap(find.widgetWithText(HButton, 'Clear search'));
    await tester.pumpAndSettle();
    expect(find.byType(ShoppingStoreCard), findsWidgets);
  });

  testWidgets('long store names do not overflow at large text scale in RTL', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    _stubStores(
      repo,
      () async => [
        StoreOut(
          id: 's1',
          name: 'سوبرماركت ' * 12,
          address: 'شارع الملك فهد ' * 6,
        ),
      ],
    );

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: _wrap(repo, locale: const Locale('ar')),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(ShoppingStoreCard), findsOneWidget);
  });

  test('filterAndSortStores sorts recently updated first', () {
    final stores = [
      StoreOut(id: 'a', name: 'A', updatedAt: DateTime.utc(2026, 1, 1)),
      StoreOut(id: 'b', name: 'B', updatedAt: DateTime.utc(2026, 5, 1)),
      const StoreOut(id: 'c', name: 'C'),
    ];
    expect(
      filterAndSortStores(
        stores,
        query: '',
        sort: ShoppingStoresSort.recentlyUpdated,
      ).map((s) => s.id),
      ['b', 'a', 'c'],
    );
    expect(
      filterAndSortStores(
        stores,
        query: ' b ',
        sort: ShoppingStoresSort.name,
      ).map((s) => s.id),
      ['b'],
    );
  });
}
