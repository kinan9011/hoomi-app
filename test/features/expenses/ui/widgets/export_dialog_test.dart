import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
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

  Widget host({required ExportCsvSink sink, List<String>? selectedIds}) {
    return ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: Builder(
            builder: (ctx) => ElevatedButton(
              onPressed: () => showExportDialog(
                ctx,
                filters: TransactionQuery.empty().copyWith(accountId: 'a1'),
                selectedIds: selectedIds,
                sink: sink,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('export downloads the filtered CSV and hands it to the sink', (
    tester,
  ) async {
    Map<String, dynamic>? sentQuery;
    when(
      () => repo.exportTransactionsCsv(
        query: any(named: 'query'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((inv) async {
      sentQuery = inv.namedArguments[#query] as Map<String, dynamic>;
      return 'a,b\n1,2';
    });
    String? sharedCsv;
    String? sharedName;
    await tester.pumpWidget(
      host(
        selectedIds: const ['t1', 't2'],
        sink: (csv, name, _) async {
          sharedCsv = csv;
          sharedName = name;
        },
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Export 2 selected transactions to CSV?'), findsOneWidget);

    await tester.tap(find.widgetWithText(HButton, 'Export'));
    await tester.pumpAndSettle();

    expect(sharedCsv, 'a,b\n1,2');
    expect(sharedName, endsWith('.csv'));
    expect(sentQuery!['accountId'], 'a1');
    expect(sentQuery!['ids'], ['t1', 't2']);
    // Export returns all rows: paging params are not sent.
    expect(sentQuery!.containsKey('page'), isFalse);
    expect(sentQuery!.containsKey('pageSize'), isFalse);
    // Sheet closes on success.
    expect(find.widgetWithText(HButton, 'Export'), findsNothing);
  });

  testWidgets('export failure keeps the sheet open with an error', (
    tester,
  ) async {
    when(
      () => repo.exportTransactionsCsv(
        query: any(named: 'query'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('boom'));
    var shared = false;
    await tester.pumpWidget(host(sink: (_, _, _) async => shared = true));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Export'));
    await tester.pumpAndSettle();

    expect(shared, isFalse);
    expect(
      find.text('Could not export transactions. Try again.'),
      findsOneWidget,
    );
    expect(find.widgetWithText(HButton, 'Export'), findsOneWidget);
  });
}
