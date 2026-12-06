import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transaction_form_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:hoomi_app/features/expenses/models/expenses_money.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

const _main = AccountOut(
  id: 'a1',
  name: 'Main',
  currency: 'usd',
  accountType: 'cash',
);
const _archived = AccountOut(
  id: 'a0',
  name: 'Old',
  currency: 'usd',
  accountType: 'cash',
  status: AccountStatus.archived,
);

TransactionOut _tx({
  String id = 'tx1',
  String amount = '1250',
  TransactionType type = TransactionType.expense,
  List<TagOut> tags = const [],
}) => TransactionOut(
  id: id,
  type: type,
  accountId: 'a1',
  amount: amount,
  transactionTime: '1700000000000',
  tags: tags,
);

void main() {
  group('parseExpensesAmount', () {
    test('accepts both separators and grouping per locale', () {
      expect(parseExpensesAmount('12.50'), 12.5);
      expect(parseExpensesAmount('12,50'), 12.5);
      expect(parseExpensesAmount('1,234.56'), 1234.56);
      expect(parseExpensesAmount('1.234,56'), 1234.56);
      // A lone grouping-looking separator depends on the locale.
      expect(parseExpensesAmount('1,234'), 1234);
      expect(parseExpensesAmount('1,234', decimalSeparator: ','), 1.234);
      expect(parseExpensesAmount('1.234', decimalSeparator: ','), 1234);
      expect(parseExpensesAmount(' 1 000 '), 1000);
    });

    test('accepts Arabic-Indic digits and separators', () {
      expect(parseExpensesAmount('١٢٫٥٠'), 12.5);
      expect(parseExpensesAmount('١٬٢٣٤٫٥'), 1234.5);
    });

    test('negative values (modify balance) and invalid input', () {
      expect(parseExpensesAmount('-20'), -20);
      expect(parseExpensesAmount('−20'), -20);
      expect(parseExpensesAmount(''), isNull);
      expect(parseExpensesAmount('abc'), isNull);
    });
  });

  group('ExpensesTransactionFormScreen', () {
    late _MockRepo repo;

    setUpAll(() {
      registerFallbackValue(
        const TransactionCreate(
          type: TransactionType.expense,
          accountId: 'x',
          amount: '0',
        ),
      );
      registerFallbackValue(const TransactionUpdate());
      registerFallbackValue(const AssignTagsRequest(tagIds: []));
    });

    setUp(() {
      repo = _MockRepo();
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_archived, _main]);
      when(
        () => repo.fetchAccountBalance(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('no live balance'));
      when(
        () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <CategoryOut>[]);
      when(
        () => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <TagGroupOut>[]);
      when(
        () => repo.fetchTags(
          tagGroupId: any(named: 'tagGroupId'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <TagOut>[]);
      when(
        () => repo.fetchTemplates(
          templateType: any(named: 'templateType'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <TemplateOut>[]);
      when(
        () => repo.fetchPictures(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <PictureOut>[]);
    });

    Future<void> pumpForm(
      WidgetTester tester, {
      String? transactionId,
      String? initialCategoryId,
      void Function(Object?)? onPopped,
    }) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(
            path: '/',
            builder: (context, _) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  final result = await context.push<Object?>('/form');
                  onPopped?.call(result);
                },
                child: const Text('open'),
              ),
            ),
          ),
          GoRoute(
            path: '/form',
            builder: (_, _) => ExpensesTransactionFormScreen(
              transactionId: transactionId,
              initialCategoryId: initialCategoryId,
            ),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
          child: MaterialApp.router(
            theme: ThemeData(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            routerConfig: router,
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    Finder amountField() => find.byType(TextFormField).first;

    testWidgets('create sends cents, defaults to the first active wallet and '
        'ignores a double tap', (tester) async {
      final create = Completer<TransactionOut>();
      when(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => create.future);
      Object? popped = 'not popped';
      await pumpForm(tester, onPopped: (r) => popped = r);

      // Archived wallet is not offered as the default.
      expect(find.text('Main (USD)'), findsOneWidget);
      await tester.enterText(amountField(), '12,50');
      await tester.tap(find.text('Save Transaction'));
      await tester.tap(find.text('Save Transaction'), warnIfMissed: false);
      await tester.pump();
      create.complete(_tx());
      await tester.pumpAndSettle();

      final captured = verify(
        () => repo.createTransaction(
          captureAny(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).captured;
      expect(captured, hasLength(1));
      final body = captured.single as TransactionCreate;
      expect(body.amount, '1250');
      expect(body.accountId, 'a1');
      expect(popped, isTrue);
    });

    testWidgets('a failing tag assignment after create does not allow a '
        'duplicate re-submit', (tester) async {
      when(
        () => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <TagGroupOut>[]);
      when(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _tx());
      when(
        () => repo.fetchTemplates(
          templateType: any(named: 'templateType'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const [
          TemplateOut(
            id: 'tpl1',
            groupId: 'g',
            name: 'Coffee',
            amount: '350',
            tagIds: ['tag1'],
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 0,
            scheduleNextTime: '0',
          ),
        ],
      );
      when(
        () => repo.assignTransactionTags(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('tags down'));
      Object? popped;
      await pumpForm(tester, onPopped: (r) => popped = r);

      // Apply the template: brings tag1 and a 3.50 amount (cents → major).
      await tester.tap(find.text('Start from a template'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Coffee').last);
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextFormField, '3.50'), findsOneWidget);

      await tester.tap(find.text('Save Transaction'));
      await tester.pumpAndSettle();

      verify(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(popped, isTrue);
      expect(
        find.text('Transaction saved, but its tags could not be updated.'),
        findsOneWidget,
      );
    });

    testWidgets('edit prefills major units, round-trips the same cents and '
        'clears removed tags', (tester) async {
      when(
        () => repo.fetchTransaction(
          'tx1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _tx(
          tags: const [TagOut(id: 'tag1', name: 'Work')],
        ),
      );
      when(
        () => repo.getTransactionTags(
          'tx1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const [TagOut(id: 'tag1', name: 'Work')]);
      when(
        () => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <TagGroupOut>[]);
      when(
        () => repo.fetchTags(
          tagGroupId: any(named: 'tagGroupId'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const [TagOut(id: 'tag1', name: 'Work')]);
      when(
        () => repo.updateTransaction(
          'tx1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _tx());
      when(
        () => repo.assignTransactionTags(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      await pumpForm(tester, transactionId: 'tx1');
      // 1250 cents → 12.50, not 1250.00.
      expect(find.widgetWithText(TextFormField, '12.50'), findsOneWidget);

      // Remove the only tag, then save.
      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save Changes'));
      await tester.pumpAndSettle();

      final update =
          verify(
                () => repo.updateTransaction(
                  'tx1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as TransactionUpdate;
      expect(update.amount, '1250');
      final tags =
          verify(
                () => repo.assignTransactionTags(
                  'tx1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as AssignTagsRequest;
      expect(tags.tagIds, isEmpty);
    });

    testWidgets('edit shows a retryable error when the transaction cannot be '
        'loaded', (tester) async {
      var calls = 0;
      when(
        () => repo.fetchTransaction(
          'tx1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        calls++;
        if (calls == 1) throw Exception('offline');
        return _tx();
      });
      when(
        () => repo.getTransactionTags(
          'tx1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const <TagOut>[]);

      await pumpForm(tester, transactionId: 'tx1');
      expect(
        find.text('Could not load transaction. Try again.'),
        findsOneWidget,
      );
      expect(find.text('Save Changes'), findsNothing);

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextFormField, '12.50'), findsOneWidget);
    });

    testWidgets('modify balance accepts zero as the new balance', (
      tester,
    ) async {
      when(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _tx(type: TransactionType.modifyBalance));
      await pumpForm(tester);

      await tester.tap(find.text('Modify balance'));
      await tester.pumpAndSettle();
      await tester.enterText(amountField(), '0');
      await tester.tap(find.text('Save Transaction'));
      await tester.pumpAndSettle();

      final body =
          verify(
                () => repo.createTransaction(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as TransactionCreate;
      expect(body.type, TransactionType.modifyBalance);
      expect(body.amount, '0');
    });

    testWidgets('applying a template converts its cents amount to major '
        'units and saves the same cents (regression)', (tester) async {
      when(
        () => repo.fetchTemplates(
          templateType: any(named: 'templateType'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const [
          TemplateOut(
            id: 'tpl1',
            groupId: 'g',
            name: 'Rent',
            amount: '1250',
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 1,
            scheduleNextTime: '0',
          ),
        ],
      );
      when(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _tx());
      await pumpForm(tester);

      await tester.tap(find.text('Start from a template'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Rent').last);
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextFormField, '12.50'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, '1250.00'), findsNothing);

      await tester.tap(find.text('Save Transaction'));
      await tester.pumpAndSettle();
      final body =
          verify(
                () => repo.createTransaction(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as TransactionCreate;
      expect(body.amount, '1250');
    });

    testWidgets('category picker follows the transaction type and clears an '
        'invalid choice on type switch', (tester) async {
      when(
        () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const [
          CategoryOut(id: 'food', name: 'Food', categoryType: 'expense'),
          CategoryOut(
            id: 'fruit',
            name: 'Fruit',
            categoryType: 'expense',
            parentId: 'food',
          ),
          CategoryOut(id: 'salary', name: 'Salary', categoryType: 'income'),
        ],
      );
      when(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _tx());
      await pumpForm(tester);

      await tester.tap(find.text('None'));
      await tester.pumpAndSettle();
      expect(find.text('Salary'), findsNothing);
      // Parent stays selectable alongside its child.
      expect(find.text('Fruit').last, findsOneWidget);
      await tester.tap(find.text('Food').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Income'));
      await tester.pumpAndSettle();
      expect(find.text('Food'), findsNothing);
      expect(find.text('None'), findsOneWidget);

      await tester.enterText(amountField(), '5');
      await tester.tap(find.text('Save Transaction'));
      await tester.pumpAndSettle();
      final body =
          verify(
                () => repo.createTransaction(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as TransactionCreate;
      expect(body.type, TransactionType.income);
      expect(body.categoryId, isNull);
    });

    testWidgets('create prefills the category passed by the quick sheet', (
      tester,
    ) async {
      when(
        () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const [
          CategoryOut(id: 'food', name: 'Food', categoryType: 'expense'),
        ],
      );
      when(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _tx());
      await pumpForm(tester, initialCategoryId: 'food');

      expect(find.text('Food'), findsOneWidget);
      await tester.enterText(amountField(), '5');
      await tester.tap(find.text('Save Transaction'));
      await tester.pumpAndSettle();
      final body =
          verify(
                () => repo.createTransaction(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as TransactionCreate;
      expect(body.categoryId, 'food');
    });

    testWidgets('tag picker: chips toggle, a new tag is created and selected, '
        'Apply returns the set', (tester) async {
      registerFallbackValue(const TagCreate(name: 'x', color: '#000000'));
      when(
        () => repo.fetchTags(
          tagGroupId: any(named: 'tagGroupId'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const [
          TagOut(id: 'tag1', name: 'Work'),
          TagOut(id: 'tag2', name: 'Home'),
        ],
      );
      when(
        () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const TagOut(id: 'tag3', name: 'Gym'));
      when(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _tx());
      when(
        () => repo.assignTransactionTags(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await pumpForm(tester);

      await tester.tap(find.widgetWithText(HChip, 'Add tag'));
      await tester.pumpAndSettle();
      final sheet = find.byType(GlassFooterSheet);
      expect(sheet, findsOneWidget);
      expect(
        find.descendant(of: sheet, matching: find.byType(HField)),
        findsOneWidget,
      );
      expect(find.byType(CheckboxListTile), findsNothing);

      await tester.tap(find.widgetWithText(HChip, 'Work'));
      await tester.pump();
      expect(
        tester.widget<HChip>(find.widgetWithText(HChip, 'Work')).selected,
        isTrue,
      );
      // Toggle Home on and off again.
      await tester.tap(find.widgetWithText(HChip, 'Home'));
      await tester.pump();
      await tester.tap(find.widgetWithText(HChip, 'Home'));
      await tester.pump();

      // Inline create.
      await tester.tap(find.widgetWithText(HButton, 'Add new tag…'));
      await tester.pump();
      await tester.enterText(
        find.descendant(of: sheet, matching: find.byType(TextField)).last,
        'Gym',
      );
      await tester.tap(find.widgetWithText(HButton, 'Apply').first);
      await tester.pumpAndSettle();
      verify(
        () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);

      await tester.tap(find.widgetWithText(HButton, 'Apply').last);
      await tester.pumpAndSettle();
      expect(find.byType(GlassFooterSheet), findsNothing);

      await tester.enterText(amountField(), '5');
      await tester.tap(find.text('Save Transaction'));
      await tester.pumpAndSettle();
      final tags =
          verify(
                () => repo.assignTransactionTags(
                  any(),
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as AssignTagsRequest;
      expect(tags.tagIds.toSet(), {'tag1', 'tag3'});
    });

    testWidgets('an unknown deep-linked categoryId is sent as no category', (
      tester,
    ) async {
      when(
        () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const [
          CategoryOut(id: 'food', name: 'Food', categoryType: 'expense'),
        ],
      );
      when(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _tx());
      await pumpForm(tester, initialCategoryId: 'gone');

      await tester.enterText(amountField(), '5');
      await tester.tap(find.text('Save Transaction'));
      await tester.pumpAndSettle();
      final body =
          verify(
                () => repo.createTransaction(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as TransactionCreate;
      expect(body.categoryId, isNull);
    });

    testWidgets('expense with zero amount is rejected', (tester) async {
      await pumpForm(tester);
      await tester.enterText(amountField(), '0');
      await tester.tap(find.text('Save Transaction'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a valid positive amount'), findsOneWidget);
      verifyNever(
        () => repo.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });
  });
}
