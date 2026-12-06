import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_detail_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_toggle_capture_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

/// The real capture dialog + detail controller; only the repository is
/// mocked.

class _MockRepo extends Mock implements ShoppingRepository {}

const _list = ShoppingListOut(
  id: 'list-1',
  name: 'Weekly',
  status: ShoppingListStatus.active,
);

const _milk = ShoppingItemOut(
  id: 'milk',
  name: 'Milk',
  quantity: 2,
  unit: 'liters',
  checked: false,
  estimatedPrice: 199,
);

void main() {
  late _MockRepo repo;
  late List<ShoppingItemOut> serverItems;
  bool? dialogResult;

  setUpAll(() {
    registerFallbackValue(const ShoppingItemUpdate());
  });

  setUp(() {
    repo = _MockRepo();
    serverItems = [_milk];
    dialogResult = null;
    when(
      () => repo.fetchList('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _list);
    when(
      () => repo.fetchItems('list-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => List.of(serverItems));
  });

  Future<void> openDialog(WidgetTester tester, ShoppingItemOut item) async {
    final container = ProviderContainer(
      overrides: [
        shoppingRepositoryProvider.overrideWithValue(repo),
        shoppingSSEProvider(
          'list-1',
        ).overrideWith((ref) => const Stream.empty()),
      ],
    );
    addTearDown(container.dispose);
    // As on the detail screen, the list is loaded before the dialog opens.
    container.listen(shoppingDetailControllerProvider('list-1'), (_, _) {});
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  dialogResult = await showDialog<bool>(
                    context: context,
                    builder: (_) => ShoppingToggleCaptureDialog(
                      listId: 'list-1',
                      item: item,
                    ),
                  );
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
  }

  Future<void> enterActuals(
    WidgetTester tester,
    String qty,
    String price,
  ) async {
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Actual quantity'),
      qty,
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Actual price'),
      price,
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
  }

  testWidgets('prefills the estimate and checks the item with the actuals', (
    tester,
  ) async {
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
      serverItems = [
        _milk.copyWith(checked: true, actualQuantity: 3, actualPrice: 450),
      ];
      return serverItems.single;
    });

    await openDialog(tester, _milk);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('1.99'), findsOneWidget);

    await enterActuals(tester, '3', '4.50');

    verify(
      () => repo.toggleItem(
        'list-1',
        'milk',
        checked: any(named: 'checked'),
        actualQuantity: 3,
        actualPrice: 450,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(dialogResult, isTrue);
  });

  testWidgets('empty fields check the item without actuals', (tester) async {
    when(
      () => repo.toggleItem(
        'list-1',
        'milk',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _milk.copyWith(checked: true));

    await openDialog(tester, _milk);
    await enterActuals(tester, '', '');

    verify(
      () => repo.toggleItem(
        'list-1',
        'milk',
        checked: any(named: 'checked'),
        actualQuantity: null,
        actualPrice: null,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  testWidgets('an already checked item is updated, never toggled back', (
    tester,
  ) async {
    final checked = _milk.copyWith(checked: true);
    serverItems = [checked];
    when(
      () => repo.updateItem(
        'list-1',
        'milk',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => checked.copyWith(actualPrice: 250));

    await openDialog(tester, checked);
    await enterActuals(tester, '2', '2.50');

    final update =
        verify(
              () => repo.updateItem(
                'list-1',
                'milk',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ShoppingItemUpdate;
    expect(update.actualPrice, 250);
    expect(update.actualQuantity, 2);
    verifyNever(
      () => repo.toggleItem(
        any(),
        any(),
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
    expect(dialogResult, isTrue);
  });

  testWidgets('invalid input is rejected before any request', (tester) async {
    await openDialog(tester, _milk);
    await enterActuals(tester, '2', 'abc');

    expect(find.text('Save'), findsOneWidget, reason: 'dialog stays open');
    verifyNever(
      () => repo.toggleItem(
        any(),
        any(),
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('a failed save keeps the dialog open and says so', (
    tester,
  ) async {
    when(
      () => repo.toggleItem(
        'list-1',
        'milk',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('offline'));

    await openDialog(tester, _milk);
    await enterActuals(tester, '3', '4.50');

    expect(
      find.text('Could not save the actual quantity and price. Try again.'),
      findsOneWidget,
    );
    expect(find.text('Save'), findsOneWidget);
    expect(dialogResult, isNull);
  });
}
