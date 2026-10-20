import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_list_detail_screen.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_detail_item_tile.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

const _list = ShoppingListOut(
  id: 'list-1',
  name: 'Weekend groceries',
  status: ShoppingListStatus.active,
  itemCount: 2,
  checkedCount: 1,
);

const _apples = ShoppingItemOut(
  id: 'a',
  name: 'Apples',
  quantity: 3,
  unit: 'pieces',
  checked: true,
);
const _bananas = ShoppingItemOut(
  id: 'b',
  name: 'Bananas',
  quantity: 2,
  unit: 'kg',
  checked: false,
);

Widget _app(_MockRepo repo, {Locale? locale, double textScale = 1}) {
  return ProviderScope(
    overrides: [
      shoppingRepositoryProvider.overrideWithValue(repo),
      shoppingSSEProvider('list-1').overrideWith((ref) => const Stream.empty()),
      appPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
      seasonalProvider(
        DateTime.now().month,
      ).overrideWith((ref) async => const SeasonalResult()),
    ],
    child: MaterialApp(
      locale: locale,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const ShoppingListDetailScreen(listId: 'list-1', showAppBar: true),
    ),
  );
}

void main() {
  late _MockRepo repo;

  setUpAll(() {
    registerFallbackValue(
      const ShoppingItemCreate(name: '', quantity: 1, unit: ''),
    );
    registerFallbackValue(const ShoppingItemUpdate());
  });

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <StoreOut>[]);
  });

  void stubData(List<ShoppingItemOut> items, {ShoppingListOut list = _list}) {
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => list);
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => List.of(items));
  }

  Future<void> pump(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 860));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_app(repo));
  }

  testWidgets('loading keeps the AppBar and shows the loader', (tester) async {
    final pending = Completer<ShoppingListOut>();
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => pending.future);

    await pump(tester);
    await tester.pump();

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.text('Loading list…'), findsOneWidget);
  });

  testWidgets('load failure keeps the AppBar and retries', (tester) async {
    var calls = 0;
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      calls++;
      if (calls == 1) throw Exception('offline');
      return _list;
    });
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const [_bananas]);

    await pump(tester);
    await tester.pumpAndSettle();

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.text('Could not load list. Pull to refresh.'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Bananas'), findsOneWidget);
    expect(find.text('Weekend groceries'), findsOneWidget);
  });

  testWidgets('not found keeps the AppBar', (tester) async {
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NotFoundException(message: 'gone'));

    await pump(tester);
    await tester.pumpAndSettle();

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(
      find.text('List not found. It may have been deleted.'),
      findsOneWidget,
    );
  });

  testWidgets('empty list offers an add button', (tester) async {
    stubData(const [], list: _list.copyWith(itemCount: 0, checkedCount: 0));

    await pump(tester);
    await tester.pumpAndSettle();

    expect(find.text('List is empty'), findsOneWidget);
    expect(find.widgetWithText(HButton, 'Add Item'), findsOneWidget);
  });

  testWidgets('data: name in AppBar, localized units, checked items last', (
    tester,
  ) async {
    stubData(const [_apples, _bananas]);

    await pump(tester);
    await tester.pumpAndSettle();

    // The list name is the page title (BigTitle) under the glass top bar.
    expect(
      find.descendant(
        of: find.byType(BigTitle),
        matching: find.text('Weekend groceries'),
      ),
      findsOneWidget,
    );
    final titles = tester
        .widgetList<ShoppingDetailItemTile>(find.byType(ShoppingDetailItemTile))
        .map((tile) => tile.item.name)
        .toList();
    expect(titles, ['Bananas', 'Apples']);
    expect(find.text('2 kg'), findsOneWidget);
    expect(find.text('3 pc'), findsOneWidget);
  });

  testWidgets('a failed refresh keeps data and shows the stale banner', (
    tester,
  ) async {
    stubData(const [_bananas]);
    await pump(tester);
    await tester.pumpAndSettle();

    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/x'),
        type: DioExceptionType.connectionError,
      ),
    );
    await tester.fling(find.text('Bananas'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();

    expect(find.text('Bananas'), findsOneWidget);
    expect(
      find.text('Could not refresh this list. Showing the last loaded data.'),
      findsOneWidget,
    );
  });

  testWidgets('swipe deletes with Undo that re-creates the item', (
    tester,
  ) async {
    stubData(const [_bananas]);
    when(
      () => repo.deleteItem(
        'list-1',
        'b',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});
    when(
      () =>
          repo.addItem('list-1', any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _bananas.copyWith(id: 'b2'));

    await pump(tester);
    await tester.pumpAndSettle();

    stubData(const []);
    await tester.drag(find.text('Bananas'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Bananas'), findsNothing);
    expect(find.text('Item deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    final created =
        verify(
              () => repo.addItem(
                'list-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ShoppingItemCreate;
    expect(created.name, 'Bananas');
    expect(created.unit, 'kg');
  });

  testWidgets('inline add of an existing name bumps its quantity', (
    tester,
  ) async {
    stubData(const [_bananas]);
    when(
      () => repo.updateItem(
        'list-1',
        'b',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _bananas.copyWith(quantity: 3));

    await pump(tester);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'bananas');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    final update =
        verify(
              () => repo.updateItem(
                'list-1',
                'b',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ShoppingItemUpdate;
    expect(update.quantity, 3);
    verifyNever(
      () => repo.addItem(any(), any(), cancelToken: any(named: 'cancelToken')),
    );
    expect(
      find.text('Bananas is already on the list. Quantity is now 3.'),
      findsOneWidget,
    );
  });

  testWidgets('Arabic RTL at 2x text on a small phone does not overflow', (
    tester,
  ) async {
    stubData([
      _bananas.copyWith(
        name: 'موز عضوي طازج من المزرعة المحلية بكمية كبيرة جداً للأسبوع',
        notes: 'ملاحظة طويلة جداً عن هذا العنصر',
        estimatedPrice: 12345,
      ),
      _apples,
    ]);
    await tester.binding.setSurfaceSize(const Size(360, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _app(repo, locale: const Locale('ar'), textScale: 2),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    // At 2x text the title, progress card and add row fill the first
    // screen; scroll the rows in.
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(ShoppingDetailItemTile), findsWidgets);
  });
}
