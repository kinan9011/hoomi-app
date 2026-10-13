import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_create_list_sheet.dart';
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
    registerFallbackValue(const ShoppingListCreate(name: ''));
    registerFallbackValue(const ShoppingListUpdate());
  });

  late _MockRepo repo;
  late ShoppingListsController controller;
  ShoppingListOut? popped;

  setUp(() {
    popped = null;
    repo = _MockRepo();
    controller = ShoppingListsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    when(
      () => repo.fetchLists(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_template]);
  });

  Future<void> openSheet(WidgetTester tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: TextButton(
              onPressed: () async {
                popped = await showModalBottomSheet<ShoppingListOut>(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => const ShoppingCreateListSheet(),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
      overrides: [
        shoppingRepositoryProvider.overrideWithValue(repo),
        shoppingListsControllerProvider.overrideWith((ref) => controller),
      ],
      height: 1200,
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Finder createButton() => find.widgetWithText(FilledButton, 'Create list');

  testWidgets('from template copies the template instead of linking it', (
    tester,
  ) async {
    const copy = ShoppingListOut(
      id: 'new',
      name: 'Weekly base — 2026-10-11',
      status: ShoppingListStatus.active,
      defaultCategory: 'mixed',
    );
    when(
      () =>
          repo.createFromTemplate('t1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => copy);
    when(
      () =>
          repo.updateList('new', any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => copy.copyWith(name: 'Saturday'));

    await openSheet(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Saturday');
    await tester.tap(find.text('Start from a template'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String>).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Weekly base').last);
    await tester.pumpAndSettle();
    await tester.tap(createButton());
    await tester.pumpAndSettle();

    verifyNever(
      () => repo.createList(any(), cancelToken: any(named: 'cancelToken')),
    );
    final update =
        verify(
              () => repo.updateList(
                'new',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ShoppingListUpdate;
    expect(update.name, 'Saturday');
    // PUT replaces every field, so unset fields keep the copy's values.
    expect(update.defaultCategory, 'mixed');
    expect(popped?.id, 'new');
  });

  testWidgets('name is optional when starting from a template', (tester) async {
    const copy = ShoppingListOut(
      id: 'new',
      name: 'Weekly base — 2026-10-11',
      status: ShoppingListStatus.active,
    );
    when(
      () =>
          repo.createFromTemplate('t1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => copy);

    await openSheet(tester);
    await tester.tap(find.text('Start from a template'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String>).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Weekly base').last);
    await tester.pumpAndSettle();
    await tester.tap(createButton());
    await tester.pumpAndSettle();

    expect(find.text('Enter a list name.'), findsNothing);
    verifyNever(
      () =>
          repo.updateList(any(), any(), cancelToken: any(named: 'cancelToken')),
    );
    expect(popped?.id, 'new');
  });

  testWidgets('keyboard submit while saving does not create twice', (
    tester,
  ) async {
    final pending = Completer<ShoppingListOut>();
    when(
      () => repo.createList(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => pending.future);

    await openSheet(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Groceries');
    await tester.tap(createButton());
    await tester.pump();
    // The budget field's "done" action used to call submit directly.
    await tester.tap(createButton(), warnIfMissed: false);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    pending.complete(
      const ShoppingListOut(
        id: 'l1',
        name: 'Groceries',
        status: ShoppingListStatus.active,
      ),
    );
    await tester.pumpAndSettle();

    verify(
      () => repo.createList(any(), cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(popped?.id, 'l1');
  });

  testWidgets('failure keeps the sheet open and reports it', (tester) async {
    when(
      () => repo.createList(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));

    await openSheet(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Groceries');
    await tester.tap(createButton());
    await tester.pumpAndSettle();

    expect(find.byType(ShoppingCreateListSheet), findsOneWidget);
    expect(find.text('Could not create list. Try again.'), findsOneWidget);
    expect(popped, isNull);
  });
}
