import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_list_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

/// Drives "Complete list" on the real detail screen + controller; only the
/// repository is mocked.

class _MockRepo extends Mock implements ShoppingRepository {}

const _list = ShoppingListOut(
  id: 'list-1',
  name: 'Costco',
  status: ShoppingListStatus.active,
);

const _milk = ShoppingItemOut(
  id: 'milk',
  name: 'Milk',
  quantity: 1,
  unit: 'pieces',
  checked: true,
);

const _loose = ShoppingItemOut(
  id: 'loose',
  name: 'Loose item',
  quantity: 1,
  unit: 'pieces',
  checked: true,
);

Widget _app(_MockRepo repo) {
  return ProviderScope(
    overrides: [
      shoppingRepositoryProvider.overrideWithValue(repo),
      shoppingSSEProvider('list-1').overrideWith((ref) => const Stream.empty()),
      appPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
      usableModulesProvider.overrideWithValue(const <String>{}),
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
  late _MockRepo repo;
  late ShoppingListOut serverList;
  late List<ShoppingItemOut> serverItems;

  setUpAll(() {
    registerFallbackValue(const CompleteListRequest());
  });

  setUp(() {
    repo = _MockRepo();
    serverList = _list;
    serverItems = [_milk, _loose];
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <StoreOut>[]);
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => serverList);
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => List.of(serverItems));
    when(
      () => repo.fetchUnlinkedItems(
        'list-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const [_loose]);
    when(
      () => repo.completeList(
        'list-1',
        request: any(named: 'request'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {
      serverList = _list.copyWith(status: ShoppingListStatus.completed);
      return serverList;
    });
  });

  // While the completion action runs the screen shows a spinner, so
  // pumpAndSettle would never return.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> openComplete(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(repo));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Complete list'));
    await settle(tester);
  }

  CompleteListRequest? sentRequest() =>
      verify(
            () => repo.completeList(
              'list-1',
              request: captureAny(named: 'request'),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).captured.single
          as CompleteListRequest?;

  testWidgets(
    'unlinked items are reviewed first, then one completion carries the actions',
    (tester) async {
      await openComplete(tester);

      expect(find.text('Unlinked items'), findsOneWidget);
      verifyNever(
        () => repo.completeList(
          any(),
          request: any(named: 'request'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );

      await tester.tap(find.text('Skip all'));
      await settle(tester);

      final request = sentRequest();
      expect(request, isNotNull);
      expect(request!.itemActions, hasLength(1));
      expect(request.itemActions.single.shoppingItemId, 'loose');
      expect(request.itemActions.single.action, 'skip');
      expect(find.text('List complete'), findsOneWidget);
    },
  );

  testWidgets('dismissing the unlinked review does not complete the list', (
    tester,
  ) async {
    await openComplete(tester);
    expect(find.text('Unlinked items'), findsOneWidget);

    await tester.binding.handlePopRoute(); // system back
    await settle(tester);

    expect(find.text('Unlinked items'), findsNothing);
    verifyNever(
      () => repo.completeList(
        any(),
        request: any(named: 'request'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('without unlinked items the list completes with no request', (
    tester,
  ) async {
    when(
      () => repo.fetchUnlinkedItems(
        'list-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const <ShoppingItemOut>[]);

    await openComplete(tester);

    expect(find.text('Unlinked items'), findsNothing);
    expect(sentRequest(), isNull);
    expect(find.text('List complete'), findsOneWidget);
  });

  testWidgets('"Check all" checks the remaining items before completing', (
    tester,
  ) async {
    serverItems = [_milk.copyWith(checked: false), _loose];
    when(
      () => repo.toggleItem(
        'list-1',
        'milk',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {
      serverItems = [_milk, _loose];
      return _milk;
    });
    when(
      () => repo.fetchUnlinkedItems(
        'list-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const <ShoppingItemOut>[]);

    await openComplete(tester);
    expect(find.text('Check all'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await settle(tester);

    verifyInOrder([
      () => repo.toggleItem(
        'list-1',
        'milk',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
      () => repo.completeList(
        'list-1',
        request: any(named: 'request'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ]);
    verifyNever(
      () => repo.toggleItem(
        'list-1',
        'loose',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('a failed completion reports it and shows no summary', (
    tester,
  ) async {
    when(
      () => repo.completeList(
        'list-1',
        request: any(named: 'request'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('offline'));

    await openComplete(tester);
    await tester.tap(find.text('Skip all'));
    await settle(tester);

    expect(find.text('Could not complete list. Try again.'), findsOneWidget);
    expect(find.text('List complete'), findsNothing);
  });
}
