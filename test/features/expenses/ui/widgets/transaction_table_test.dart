import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_table.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: Scaffold(body: child),
  );

  testWidgets(
    'renders 8 columns with checkbox selection and major-unit amounts',
    (tester) async {
      final tx = TransactionOut(
        id: 'tx1',
        type: TransactionType.expense,
        accountId: 'a1',
        amount: '5000', // Int64String cents
        merchant: 'Cafe',
        transactionTime: '1700000000000',
      );
      final data = TransactionListOut(transactions: [tx]);
      await tester.pumpWidget(
        wrap(
          TransactionTable(
            data: data,
            accountsById: const {},
            categoriesById: const {},
            selectedIds: const <String>{},
            onToggleRow: (_) {},
            onEdit: (_) {},
            onDelete: (_) {},
            onTap: (_) {},
          ),
        ),
      );
      expect(find.byType(DataTable), findsOneWidget);
      expect(find.text('Date'), findsOneWidget);
      expect(find.text('Type'), findsOneWidget);
      expect(find.text('Comment'), findsOneWidget);
      expect(find.text('Category'), findsOneWidget);
      expect(find.text('Account'), findsOneWidget);
      expect(find.text('Tags'), findsOneWidget);
      expect(find.text('Amount'), findsOneWidget);
      // Bulk selection is discoverable: header "select all" + one per row.
      expect(find.byType(Checkbox), findsNWidgets(2));
      expect(find.text('\u221250.00'), findsOneWidget);
    },
  );
}
