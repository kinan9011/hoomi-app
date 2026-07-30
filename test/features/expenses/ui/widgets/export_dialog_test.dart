import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/export_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(<String, dynamic>{});
  });

  testWidgets('export button calls repository with filters', (tester) async {
    when(() => repo.exportTransactionsCsv(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => 'a,b\n1,2');
    await tester.pumpWidget(ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (ctx) => ElevatedButton(
            onPressed: () => showExportDialog(
              ctx,
              filters: TransactionQuery.empty().copyWith(accountId: 'a1'),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final l10n = AppLocalizations.of(
      tester.element(find.byType(AlertDialog)),
    )!;
    await tester.tap(
      find.widgetWithText(FilledButton, l10n.expensesTransactionsAllExport),
    );
    await tester.pumpAndSettle();
    verify(() => repo.exportTransactionsCsv(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });
}
