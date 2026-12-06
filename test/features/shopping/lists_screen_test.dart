import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_lists_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

ShoppingListOut _list(
  String id,
  String name, {
  ShoppingListStatus status = ShoppingListStatus.active,
  bool isTemplate = false,
  String description = '',
  DateTime? updatedAt,
}) => ShoppingListOut(
  id: id,
  name: name,
  description: description,
  status: status,
  isTemplate: isTemplate,
  itemCount: 4,
  checkedCount: 1,
  createdAt: DateTime.utc(2026),
  updatedAt: updatedAt ?? DateTime.utc(2026),
);

void main() {
  setUpAll(() {
    registerFallbackValue(const ShoppingListQuery());
  });

  late _MockRepo repo;
  late ShoppingListsController controller;

  setUp(() {
    repo = _MockRepo();
    controller = ShoppingListsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
  });

  List<Override> overrides() => [
    shoppingListsControllerProvider.overrideWith((ref) => controller),
    // Home extras stay off the network: no frequent buys, food off.
    frequencyProvider.overrideWith(
      (ref, limit) async => const FrequencyResult(),
    ),
    usableModulesProvider.overrideWithValue(const <String>{}),
  ];

  Future<void> pumpLists(
    WidgetTester tester, {
    bool settle = true,
    MatrixLocale locale = kMatrixLocaleEn,
  }) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const ShoppingListsScreen(showAppBar: false),
      overrides: overrides(),
      settle: settle,
      locale: locale,
    );
  }

  testWidgets('shows a loading placeholder before the first load', (
    tester,
  ) async {
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loading,
    );
    await pumpLists(tester, settle: false);

    expect(find.bySemanticsLabel('Loading lists…'), findsWidgets);
  });

  testWidgets('blocking error offers retry that reloads', (tester) async {
    when(
      () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_list('l1', 'Costco Run')]);
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.failure,
      error: Exception('offline'),
    );
    await pumpLists(tester);

    await tester.tap(find.text('Retry').first);
    await tester.pumpAndSettle();

    verify(
      () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.text('Costco Run'), findsOneWidget);
  });

  testWidgets('empty active tab offers create and template entry points', (
    tester,
  ) async {
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: [_list('t1', 'Weekly base', isTemplate: true)],
    );
    await pumpLists(tester);

    expect(find.text('Create list'), findsOneWidget);
    expect(find.text('Start from a template'), findsOneWidget);
    // Templates never show up as lists.
    expect(find.text('Weekly base'), findsNothing);
  });

  testWidgets('stale-data banner shows when a reload fails with data', (
    tester,
  ) async {
    // The controller keeps status=loaded on a failed reload; only `error`
    // changes. The banner used to key off status and never appeared.
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: [_list('l1', 'Costco Run')],
      error: Exception('offline'),
    );
    await pumpLists(tester);

    expect(
      find.text('Could not refresh lists. Showing the last loaded data.'),
      findsOneWidget,
    );
  });

  testWidgets('lists newest first and filters by search', (tester) async {
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: [
        _list('old', 'Old list', updatedAt: DateTime.utc(2026, 1, 1)),
        _list(
          'new',
          'New list',
          description: 'party snacks',
          updatedAt: DateTime.utc(2026, 5, 1),
        ),
      ],
    );
    await pumpLists(tester);

    final newY = tester.getTopLeft(find.text('New list')).dy;
    final oldY = tester.getTopLeft(find.text('Old list')).dy;
    expect(newY, lessThan(oldY));

    await tester.enterText(find.byType(TextField), 'snack');
    await tester.pumpAndSettle();
    expect(find.text('New list'), findsOneWidget);
    expect(find.text('Old list'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No lists match your search.'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Old list'), findsOneWidget);
  });

  group('archive', () {
    final list = _list('l1', 'Costco Run');

    void stubArchive() {
      when(
        () => repo.archiveList('l1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => list.copyWith(status: ShoppingListStatus.archived),
      );
      when(
        () => repo.unarchiveList('l1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => list);
      controller.state = controller.state.copyWith(
        status: ShoppingListsStatus.loaded,
        items: [list],
      );
    }

    Future<void> archiveFromMenu(WidgetTester tester) async {
      await tester.tap(find.byTooltip('More actions').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Archive'));
      await tester.pumpAndSettle();
    }

    testWidgets('is sent right away and Undo unarchives', (tester) async {
      stubArchive();
      await pumpLists(tester);

      await archiveFromMenu(tester);
      verify(
        () => repo.archiveList('l1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(find.text('List archived'), findsOneWidget);
      expect(find.text('Costco Run'), findsNothing);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      verify(
        () => repo.unarchiveList('l1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(find.text('Costco Run'), findsOneWidget);
      expect(find.text('List restored'), findsOneWidget);
    });

    testWidgets('failure keeps the list active', (tester) async {
      stubArchive();
      when(
        () => repo.archiveList('l1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('boom'));
      await pumpLists(tester);

      await archiveFromMenu(tester);
      expect(find.text('Could not archive. Try again.'), findsOneWidget);
      expect(find.text('Costco Run'), findsOneWidget);
      expect(find.text('Undo'), findsNothing);
    });

    testWidgets('an archived list can be restored from its menu', (
      tester,
    ) async {
      stubArchive();
      controller.state = controller.state.copyWith(
        items: [list.copyWith(status: ShoppingListStatus.archived)],
      );
      await pumpLists(tester);

      // The compact tab bar scrolls; bring the last tab into view first.
      await tester.ensureVisible(find.text('Archived'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Archived'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('More actions').last);
      await tester.pumpAndSettle();
      expect(find.text('Archive'), findsNothing);
      await tester.tap(find.text('Restore'));
      await tester.pumpAndSettle();

      verify(
        () => repo.unarchiveList('l1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(find.text('List restored'), findsOneWidget);
      expect(find.text('Costco Run'), findsNothing);
    });
  });

  testWidgets('delete asks for confirmation first', (tester) async {
    final list = _list('l1', 'Costco Run');
    when(
      () => repo.deleteList('l1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    when(
      () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: [list],
    );
    await pumpLists(tester);

    await tester.tap(find.byTooltip('More actions').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete list'));
    await tester.pumpAndSettle();
    expect(find.text('Delete "Costco Run"?'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();
    verify(
      () => repo.deleteList('l1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.text('List deleted'), findsOneWidget);
  });

  testWidgets('long names and descriptions fit at 2x text in RTL', (
    tester,
  ) async {
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: [
        _list(
          'l1',
          'A very long shopping list name that keeps going and going ' * 3,
          description: 'Long description that should wrap and clamp ' * 5,
        ),
      ],
    );
    for (final width in [320.0, 768.0]) {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const ShoppingListsScreen(showAppBar: false),
        overrides: overrides(),
        width: width,
        locale: kMatrixLocaleArScaled,
      );
      expect(tester.takeException(), isNull, reason: 'width $width');
    }
  });
}
