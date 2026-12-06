import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/transactions_query_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_filter_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const TransactionListOut());
  });

  Widget wrap(Widget child) => ProviderScope(
    overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(body: child),
    ),
  );

  testWidgets('search field updates keyword with debounce', (tester) async {
    await tester.pumpWidget(
      wrap(
        Consumer(
          builder: (context, ref, _) {
            ref.watch(transactionListControllerProvider(null));
            return TransactionFilterBar(
              state: ref.watch(transactionsQueryControllerProvider(null)),
              accounts: const [],
              categories: const [],
              tags: const [],
              tagGroups: const [],
              referenceLoading: false,
              controller: ref.read(
                transactionsQueryControllerProvider(null).notifier,
              ),
            );
          },
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'lunch');
    await tester.pump(const Duration(milliseconds: 350));
    final state = ProviderScope.containerOf(
      tester.element(find.byType(TransactionFilterBar)),
    ).read(transactionsQueryControllerProvider(null));
    expect(state.query.keyword, 'lunch');
  });

  testWidgets('reset filters cancels pending debounced keyword', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        Consumer(
          builder: (context, ref, _) {
            ref.watch(transactionListControllerProvider(null));
            return TransactionFilterBar(
              state: ref.watch(transactionsQueryControllerProvider(null)),
              accounts: const [],
              categories: const [],
              tags: const [],
              tagGroups: const [],
              referenceLoading: false,
              controller: ref.read(
                transactionsQueryControllerProvider(null).notifier,
              ),
            );
          },
        ),
      ),
    );
    await tester.pump();

    final controller = ProviderScope.containerOf(
      tester.element(find.byType(TransactionFilterBar)),
    ).read(transactionsQueryControllerProvider(null).notifier);

    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pump();
    controller.resetFilters();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 400));

    final state = ProviderScope.containerOf(
      tester.element(find.byType(TransactionFilterBar)),
    ).read(transactionsQueryControllerProvider(null));
    expect(state.query.keyword, isNull);
  });

  testWidgets('type dropdown toggles filter', (tester) async {
    await tester.pumpWidget(
      wrap(
        Consumer(
          builder: (context, ref, _) {
            ref.watch(transactionListControllerProvider(null));
            return TransactionFilterBar(
              state: ref.watch(transactionsQueryControllerProvider(null)),
              accounts: const [],
              categories: const [],
              tags: const [],
              tagGroups: const [],
              referenceLoading: false,
              controller: ref.read(
                transactionsQueryControllerProvider(null).notifier,
              ),
            );
          },
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.byType(DropdownButton<TransactionType?>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Expense').last);
    await tester.pumpAndSettle();
    final state = ProviderScope.containerOf(
      tester.element(find.byType(TransactionFilterBar)),
    ).read(transactionsQueryControllerProvider(null));
    expect(state.query.type, TransactionType.expense);
  });
}
