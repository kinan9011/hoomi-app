import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_templates_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

const _template = ShoppingListOut(
  id: 't1',
  name: 'Weekly base',
  status: ShoppingListStatus.active,
  isTemplate: true,
  itemCount: 5,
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

  Future<String Function()> pumpTemplates(WidgetTester tester) async {
    final router = await pumpScreenAt(
      tester,
      screenBuilder: () => const ShoppingTemplatesScreen(showAppBar: true),
      overrides: [
        shoppingListsControllerProvider.overrideWith((ref) => controller),
      ],
    );
    // `push` stacks a match without changing the base uri.
    return () =>
        router.routerDelegate.currentConfiguration.matches.last.matchedLocation;
  }

  testWidgets('empty state explains how to make a template', (tester) async {
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.empty,
    );
    await pumpTemplates(tester);

    // Only the empty-state title; the zero count chip is hidden.
    expect(find.text('No templates'), findsOneWidget);
    expect(find.text('Go to shopping lists'), findsOneWidget);
    expect(find.byType(GlassTopBar), findsOneWidget);
  });

  testWidgets('stale-data banner shows when a refresh fails with data', (
    tester,
  ) async {
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: const [_template],
      error: Exception('offline'),
    );
    await pumpTemplates(tester);

    expect(
      find.text('Templates may be out of date. Pull down to try again.'),
      findsOneWidget,
    );
  });

  testWidgets('blocking error keeps the app bar and offers retry', (
    tester,
  ) async {
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.failure,
      error: Exception('offline'),
    );
    await pumpTemplates(tester);

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('using a template opens the new list', (tester) async {
    when(
      () =>
          repo.createFromTemplate('t1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const ShoppingListOut(
        id: 'new-list',
        name: 'Weekly base — 2026-10-11',
        status: ShoppingListStatus.active,
      ),
    );
    when(
      () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const [_template]);
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: const [_template],
    );
    final location = await pumpTemplates(tester);

    await tester.tap(find.text('Use template'));
    await tester.pumpAndSettle();

    verify(
      () =>
          repo.createFromTemplate('t1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(location(), '/shopping/new-list');
  });

  testWidgets('delete asks for confirmation and reports success', (
    tester,
  ) async {
    when(
      () => repo.deleteList('t1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    when(
      () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);
    controller.state = controller.state.copyWith(
      status: ShoppingListsStatus.loaded,
      items: const [_template],
    );
    await pumpTemplates(tester);

    await tester.tap(find.byTooltip('More template actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete template'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(FilledButton),
      ),
    );
    await tester.pumpAndSettle();
    verify(
      () => repo.deleteList('t1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.text('Template deleted'), findsOneWidget);
  });
}
