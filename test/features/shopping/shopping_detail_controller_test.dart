import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_detail_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_list_detail_screen.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_detail_item_tile.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

const _list = ShoppingListOut(
  id: 'list-1',
  name: 'List',
  status: ShoppingListStatus.active,
);

class _DelayedPreferencesStore implements ServerPreferencesStore {
  _DelayedPreferencesStore(this._values);

  final Map<String, String> _values;
  final Completer<void> _loadGate = Completer<void>();

  void releaseLoad() => _loadGate.complete();

  @override
  Future<String?> getString(String key) async {
    final value = _values[key];
    await _loadGate.future;
    return value;
  }

  @override
  Future<void> setString(String key, String value) async {
    _values[key] = value;
  }

  @override
  Future<void> remove(String key) async {
    _values.remove(key);
  }
}

void _stubDetailRepository(_MockShoppingRepository repo) {
  when(
    () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => _list);
  when(
    () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async => const [
      ShoppingItemOut(
        id: 'a',
        name: 'Apples',
        quantity: 1,
        unit: 'x',
        checked: false,
      ),
      ShoppingItemOut(
        id: 'b',
        name: 'Bananas',
        quantity: 1,
        unit: 'x',
        checked: false,
      ),
    ],
  );
  when(
    () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const <StoreOut>[]);
}

Widget _detailScreen(
  _MockShoppingRepository repo,
  ServerPreferencesStore prefs,
) {
  return ProviderScope(
    overrides: [
      shoppingRepositoryProvider.overrideWithValue(repo),
      shoppingSSEProvider('list-1').overrideWith((ref) => const Stream.empty()),
      appPreferencesStoreProvider.overrideWithValue(prefs),
      seasonalProvider(
        DateTime.now().month,
      ).overrideWith((ref) async => const SeasonalResult()),
    ],
    child: MaterialApp(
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
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
  });

  group('shoppingDetailControllerProvider SSE state', () {
    late _MockShoppingRepository repo;

    setUp(() {
      repo = _MockShoppingRepository();
      when(
        () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _list);
      when(
        () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <ShoppingItemOut>[]);
    });

    test(
      'isSseConnected flips to true when the service emits its post-handshake connectionCount sentinel',
      () async {
        // Simulates the service's post-handshake behavior (see
        // [ShoppingSSEService._doConnect]): a single
        // connectionCount(count: 1) event is pushed as soon as the SSE
        // handshake completes, so subscribers see AsyncData even when the
        // server has no mutations to push. This is the receipt the
        // controller uses to flip the connectivity flag.
        final sseController = StreamController<ShoppingSSEEvent>();
        addTearDown(sseController.close);

        final container = ProviderContainer(
          overrides: [
            shoppingRepositoryProvider.overrideWithValue(repo),
            shoppingSSEProvider(
              'list-1',
            ).overrideWith((ref) => sseController.stream),
          ],
        );
        addTearDown(container.dispose);

        // Subscribe to the controller provider so autoDispose does not tear
        // it down between event delivery and our state read.
        final controllerSub = container.listen<ShoppingDetailState>(
          shoppingDetailControllerProvider('list-1'),
          (prev, next) {},
        );
        addTearDown(controllerSub.close);

        sseController.add(
          ShoppingSSEEvent(
            type: ShoppingSSEEventType.connectionCount,
            count: 1,
          ),
        );

        for (var i = 0; i < 5; i++) {
          await Future<void>.delayed(Duration.zero);
        }

        final state = container.read(
          shoppingDetailControllerProvider('list-1'),
        );
        expect(state.isSseConnected, isTrue);
      },
    );

    test(
      'isSseConnected flips to false on connectionLost and back to true on a fresh connectionCount',
      () async {
        final sseController = StreamController<ShoppingSSEEvent>();
        addTearDown(sseController.close);

        final container = ProviderContainer(
          overrides: [
            shoppingRepositoryProvider.overrideWithValue(repo),
            shoppingSSEProvider(
              'list-1',
            ).overrideWith((ref) => sseController.stream),
          ],
        );
        addTearDown(container.dispose);

        final controllerSub = container.listen<ShoppingDetailState>(
          shoppingDetailControllerProvider('list-1'),
          (prev, next) {},
        );
        addTearDown(controllerSub.close);

        sseController.add(
          const ShoppingSSEEvent(
            type: ShoppingSSEEventType.connectionCount,
            count: 1,
          ),
        );
        for (var i = 0; i < 5; i++) {
          await Future<void>.delayed(Duration.zero);
        }
        expect(
          container
              .read(shoppingDetailControllerProvider('list-1'))
              .isSseConnected,
          isTrue,
        );

        sseController.add(
          const ShoppingSSEEvent(type: ShoppingSSEEventType.connectionLost),
        );
        for (var i = 0; i < 5; i++) {
          await Future<void>.delayed(Duration.zero);
        }
        expect(
          container
              .read(shoppingDetailControllerProvider('list-1'))
              .isSseConnected,
          isFalse,
        );

        sseController.add(
          const ShoppingSSEEvent(
            type: ShoppingSSEEventType.connectionCount,
            count: 1,
          ),
        );
        for (var i = 0; i < 5; i++) {
          await Future<void>.delayed(Duration.zero);
        }
        expect(
          container
              .read(shoppingDetailControllerProvider('list-1'))
              .isSseConnected,
          isTrue,
        );
      },
    );

    test(
      'non-handshake SSE events do not flip isSseConnected (regression: masking disconnects)',
      () async {
        final sseController = StreamController<ShoppingSSEEvent>();
        addTearDown(sseController.close);

        final container = ProviderContainer(
          overrides: [
            shoppingRepositoryProvider.overrideWithValue(repo),
            shoppingSSEProvider(
              'list-1',
            ).overrideWith((ref) => sseController.stream),
          ],
        );
        addTearDown(container.dispose);

        final controllerSub = container.listen<ShoppingDetailState>(
          shoppingDetailControllerProvider('list-1'),
          (prev, next) {},
        );
        addTearDown(controllerSub.close);

        sseController.add(
          const ShoppingSSEEvent(type: ShoppingSSEEventType.itemAdded),
        );
        for (var i = 0; i < 5; i++) {
          await Future<void>.delayed(Duration.zero);
        }
        expect(
          container
              .read(shoppingDetailControllerProvider('list-1'))
              .isSseConnected,
          isFalse,
          reason: 'item events alone must not imply a live stream',
        );
      },
    );
  });

  testWidgets('custom order survives leaving and reopening the list', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final repo = _MockShoppingRepository();
    final prefs = InMemoryServerStore();
    _stubDetailRepository(repo);

    Future<void> pumpScreen() => tester.pumpWidget(_detailScreen(repo, prefs));

    await pumpScreen();
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.sort));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Custom Order'));
    await tester.pumpAndSettle();

    tester
        .widget<SliverReorderableList>(find.byType(SliverReorderableList))
        // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
        .onReorder!(1, 0);
    await tester.pumpAndSettle();

    expect(await prefs.getString('shopping_list_sort_list-1'), 'custom');
    expect(
      jsonDecode((await prefs.getString('shopping_list_custom_order_list-1'))!),
      ['b', 'a'],
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await pumpScreen();
    await tester.pumpAndSettle();

    final titles = tester
        .widgetList<ShoppingDetailItemTile>(find.byType(ShoppingDetailItemTile))
        .map((tile) => tile.item.name)
        .toList();
    expect(titles, ['Bananas', 'Apples']);
  });

  testWidgets('malformed custom order does not suppress saved sort', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final repo = _MockShoppingRepository();
    final prefs = InMemoryServerStore();
    _stubDetailRepository(repo);
    await prefs.setString('shopping_list_sort_list-1', 'custom');
    await prefs.setString('shopping_list_custom_order_list-1', '{bad');

    await tester.pumpWidget(_detailScreen(repo, prefs));
    await tester.pumpAndSettle();

    expect(find.byType(SliverReorderableList), findsOneWidget);
  });

  testWidgets('delayed preference load does not overwrite a new sort choice', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final repo = _MockShoppingRepository();
    final prefs = _DelayedPreferencesStore({
      'shopping_list_sort_list-1': 'name_asc',
    });
    _stubDetailRepository(repo);

    await tester.pumpWidget(_detailScreen(repo, prefs));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.sort));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Custom Order'));
    await tester.pumpAndSettle();

    prefs.releaseLoad();
    await tester.pumpAndSettle();

    expect(find.byType(SliverReorderableList), findsOneWidget);
    expect(await prefs.getString('shopping_list_sort_list-1'), 'custom');
  });
}
