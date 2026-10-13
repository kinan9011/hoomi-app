import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/active_shopping_list_widget.dart';
import 'package:hoomi_app/features/shopping/data/shopping_list_preview_provider.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

ShoppingListOut _list({
  String id = 'l1',
  String name = 'Costco',
  int itemCount = 10,
  int checkedCount = 3,
  ShoppingListStatus status = ShoppingListStatus.active,
  bool isTemplate = false,
}) => ShoppingListOut(
  id: id,
  name: name,
  status: status,
  isTemplate: isTemplate,
  itemCount: itemCount,
  checkedCount: checkedCount,
  budget: 0,
  estimatedTotal: 0,
  actualTotal: 0,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

ShoppingItemOut _item({
  required String id,
  required String name,
  bool checked = false,
  int quantity = 1,
  String unit = 'pieces',
}) => ShoppingItemOut(
  id: id,
  name: name,
  quantity: quantity,
  unit: unit,
  checked: checked,
);

ShoppingListsController _controller(
  ShoppingRepository repo, {
  ShoppingListsStatus status = ShoppingListsStatus.loaded,
  List<ShoppingListOut>? items,
}) {
  final controller = ShoppingListsController(
    repository: repo,
    cancelToken: CancelToken(),
  );
  // ignore: invalid_use_of_protected_member
  controller.state = controller.state.copyWith(
    status: status,
    items: items ?? [_list()],
  );
  return controller;
}

Widget _app({
  required ShoppingRepository repo,
  required ShoppingListsController controller,
  List<ShoppingItemOut> Function()? preview,
  Locale locale = const Locale('en'),
  double textScale = 1,
}) {
  return ProviderScope(
    overrides: [
      shoppingRepositoryProvider.overrideWithValue(repo),
      shoppingListsControllerProvider.overrideWith((ref) => controller),
      if (preview != null)
        shoppingListPreviewProvider(
          'l1',
        ).overrideWith((ref) async => preview()),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: const Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: ActiveShoppingListWidget(),
        ),
      ),
    ),
  );
}

bool _checkboxValue(WidgetTester tester, String name) => tester
    .widget<CheckboxListTile>(
      find.ancestor(
        of: find.text(name),
        matching: find.byType(CheckboxListTile),
      ),
    )
    .value!;

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
    registerFallbackValue(
      const ShoppingItemCreate(name: '', quantity: 1, unit: 'pieces'),
    );
  });

  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_list()]);
  });

  testWidgets('shows progress from itemCount/checkedCount', (tester) async {
    await tester.pumpWidget(
      _app(
        repo: repo,
        controller: _controller(repo),
        preview: () => [
          _item(id: 'i1', name: 'Milk', checked: true),
          _item(id: 'i2', name: 'Eggs', quantity: 2, unit: 'kg'),
          _item(id: 'i3', name: 'Bread'),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Costco'), findsOneWidget);
    expect(find.text('3 of 10 items checked'), findsOneWidget);
    expect(find.text('30%'), findsOneWidget);
    expect(find.text('Eggs'), findsOneWidget);
    // Localized unit labels, not the raw wire value ('pieces').
    expect(find.text('2 kg'), findsOneWidget);
    expect(find.text('1 pc'), findsNWidgets(2));
  });

  testWidgets('shows empty state with a create-list action', (tester) async {
    await tester.pumpWidget(
      _app(
        repo: repo,
        controller: _controller(
          repo,
          status: ShoppingListsStatus.empty,
          items: const [],
        ),
      ),
    );
    await tester.pump();

    expect(find.text('No active shopping list'), findsOneWidget);
    expect(find.text('New List'), findsOneWidget);
  });

  testWidgets('ignores completed lists and templates', (tester) async {
    await tester.pumpWidget(
      _app(
        repo: repo,
        controller: _controller(
          repo,
          status: ShoppingListsStatus.loaded,
          items: [
            _list(id: 'done', status: ShoppingListStatus.completed),
            _list(id: 'tpl', isTemplate: true),
          ],
        ),
      ),
    );
    await tester.pump();
    expect(find.text('No active shopping list'), findsOneWidget);
  });

  testWidgets('failure state offers a retry instead of the empty copy', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        repo: repo,
        controller: _controller(
          repo,
          status: ShoppingListsStatus.failure,
          items: const [],
        ),
      ),
    );
    await tester.pump();

    expect(
      find.text('Could not load lists. Check your connection and try again.'),
      findsOneWidget,
    );
    expect(find.text('No active shopping list'), findsNothing);
  });

  testWidgets('toggle is optimistic and survives the round trip', (
    tester,
  ) async {
    var serverItems = [_item(id: 'i1', name: 'Eggs')];
    final response = Completer<ShoppingItemOut>();
    when(
      () => repo.toggleItem(
        'l1',
        'i1',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => response.future);

    await tester.pumpWidget(
      _app(
        repo: repo,
        controller: _controller(repo),
        preview: () => serverItems,
      ),
    );
    await tester.pumpAndSettle();
    expect(_checkboxValue(tester, 'Eggs'), isFalse);

    await tester.tap(find.text('Eggs'));
    await tester.pump();
    // Checked before the server answers, and the count moves with it.
    expect(_checkboxValue(tester, 'Eggs'), isTrue);
    expect(find.text('4 of 10 items checked'), findsOneWidget);

    serverItems = [_item(id: 'i1', name: 'Eggs', checked: true)];
    response.complete(serverItems.single);
    await tester.pumpAndSettle();

    expect(_checkboxValue(tester, 'Eggs'), isTrue);
    verify(
      () => repo.toggleItem(
        'l1',
        'i1',
        checked: true,
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  testWidgets('a failed toggle rolls back and explains', (tester) async {
    final response = Completer<ShoppingItemOut>();
    when(
      () => repo.toggleItem(
        'l1',
        'i1',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => response.future);

    await tester.pumpWidget(
      _app(
        repo: repo,
        controller: _controller(repo),
        preview: () => [_item(id: 'i1', name: 'Eggs')],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Eggs'));
    await tester.pump();
    expect(_checkboxValue(tester, 'Eggs'), isTrue);

    response.completeError(Exception('offline'));
    await tester.pumpAndSettle();

    expect(_checkboxValue(tester, 'Eggs'), isFalse);
    expect(find.text('3 of 10 items checked'), findsOneWidget);
    expect(
      find.text('Could not update item status. Try again.'),
      findsOneWidget,
    );
  });

  testWidgets('a remote change to the list reloads the item preview', (
    tester,
  ) async {
    var previewLoads = 0;
    final controller = _controller(repo);
    await tester.pumpWidget(
      _app(
        repo: repo,
        controller: controller,
        preview: () {
          previewLoads++;
          return [_item(id: 'i1', name: 'Eggs', checked: previewLoads > 1)];
        },
      ),
    );
    await tester.pumpAndSettle();
    expect(_checkboxValue(tester, 'Eggs'), isFalse);

    // Another member checked an item; the lists controller refreshed.
    // ignore: invalid_use_of_protected_member
    controller.state = controller.state.copyWith(
      items: [_list(checkedCount: 4)],
    );
    await tester.pumpAndSettle();

    expect(previewLoads, 2);
    expect(_checkboxValue(tester, 'Eggs'), isTrue);
    expect(find.text('4 of 10 items checked'), findsOneWidget);
  });

  testWidgets('quick add posts the item and clears the field', (tester) async {
    when(
      () => repo.addItem('l1', any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _item(id: 'new', name: 'Butter'));

    await tester.pumpWidget(
      _app(repo: repo, controller: _controller(repo), preview: () => const []),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '  Butter ');
    await tester.tap(find.byTooltip('Add item'));
    await tester.pumpAndSettle();

    final request =
        verify(
              () => repo.addItem(
                'l1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ShoppingItemCreate;
    expect(request.name, 'Butter');
    expect(request.unit, PantryUnit.piece.toJson());
    expect(find.text('Butter'), findsNothing); // field cleared
  });

  for (final locale in const [Locale('en'), Locale('ar'), Locale('de')]) {
    testWidgets('fits 320px at 200% text (${locale.languageCode})', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _app(
          repo: repo,
          controller: _controller(
            repo,
            items: [
              _list(name: 'Weekly groceries for the whole family and guests'),
            ],
          ),
          preview: () => [
            _item(
              id: 'i1',
              name: 'Organic free-range eggs from the farmers market',
              quantity: 12,
            ),
          ],
          locale: locale,
          textScale: 2,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
