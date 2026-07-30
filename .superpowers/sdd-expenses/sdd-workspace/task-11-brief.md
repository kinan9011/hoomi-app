## Task 11: Build TransactionListRow, TransactionTable, and Totals cards

**Files:**
- Create: `lib/features/expenses/ui/widgets/transaction_list_row.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_table.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_totals_card.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_selection_bar.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_pagination.dart`
- Tests: matching `test/features/expenses/ui/widgets/*_test.dart`

**Interfaces:**
- `TransactionListRow({required TransactionOut tx, required AccountOut? account, required CategoryOut? category, required VoidCallback onTap, required VoidCallback onEdit, required VoidCallback onDelete})`
- `TransactionTable({required TransactionListOut data, required Map<String, AccountOut> accountsById, required Map<String, CategoryOut> categoriesById, required Set<String> selectedIds, required ValueChanged<String?> onToggleRow, required ValueChanged<bool?> onToggleAll, required void Function(String) onEdit, required void Function(String) onDelete, required void Function(String) onTap})`
- `TransactionTotalsCard({required TransactionListOut data, required int selectedCount, required TransactionView view, required ValueChanged<TransactionView> onViewChanged})`
- `TransactionSelectionBar({required int selectedCount, required VoidCallback onClear, required VoidCallback onDelete})`
- `TransactionPagination({required TransactionQuery query, required int totalCount, required ValueChanged<int> onPageSizeChanged, required VoidCallback onPrev, required VoidCallback onNext})`

- [ ] **Step 1: Write failing tests (one per widget)**

Five small widget test files. Each defines the widget, verifies a key behavior (row shows merchant/title, table has correct column count, totals card shows totals, selection bar shows count, pagination bounds). Use the existing `expenses_transaction_amount_screens_test.dart` patterns.

`test/features/expenses/ui/widgets/transaction_list_row_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_list_row.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: child),
      );

  testWidgets('renders merchant, amount, and currency badge', (tester) async {
    final tx = TransactionOut(
      id: 'tx1',
      type: TransactionType.expense,
      accountId: 'a1',
      amount: '123.45',
      merchant: 'Acme',
      transactionTime: '1700000000000',
    );
    final account = AccountOut(
      id: 'a1',
      name: 'Main',
      currency: 'usd',
      accountType: 'cash',
      status: AccountStatus.active,
      balance: '0',
    );
    await tester.pumpWidget(wrap(TransactionListRow(
      tx: tx,
      account: account,
      category: null,
      onTap: () {},
      onEdit: () {},
      onDelete: () {},
    )));
    expect(find.text('Acme'), findsOneWidget);
    expect(find.text('USD'), findsOneWidget);
    expect(find.text('-123.45'), findsOneWidget);
  });
}
```

Add equivalent files for `transaction_table_test.dart` (asserts 9 columns), `transaction_totals_card_test.dart` (asserts income/expense/net), `transaction_selection_bar_test.dart` (asserts Delete enables when count > 0), `transaction_pagination_test.dart` (asserts Next disabled at last page).

- [ ] **Step 2: Run tests to verify they fail**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_list_row_test.dart test/features/expenses/ui/widgets/transaction_table_test.dart test/features/expenses/ui/widgets/transaction_totals_card_test.dart test/features/expenses/ui/widgets/transaction_selection_bar_test.dart test/features/expenses/ui/widgets/transaction_pagination_test.dart`
Expected: FAIL — widgets do not exist.

- [ ] **Step 3: Implement TransactionListRow**

```dart
// lib/features/expenses/ui/widgets/transaction_list_row.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/expenses_models.dart';

class TransactionListRow extends StatelessWidget {
  const TransactionListRow({
    super.key,
    required this.tx,
    required this.account,
    required this.category,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final TransactionOut tx;
  final AccountOut? account;
  final CategoryOut? category;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  Color _amountColor(BuildContext context) {
    switch (tx.type) {
      case TransactionType.income:
        return Colors.green.shade700;
      case TransactionType.expense:
        return Theme.of(context).colorScheme.error;
      default:
        return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }

  String _sign() => switch (tx.type) {
        TransactionType.income => '+',
        TransactionType.expense => '-',
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final title = tx.merchant.isNotEmpty
        ? tx.merchant
        : (category?.name ?? account?.name ?? '');
    final ts = tx.date;
    final time = ts == null ? '' : DateFormat.Hm().format(ts);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  if (tx.comment.isNotEmpty)
                    Text(tx.comment, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(time, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${_sign()}${tx.amount}',
                  style: TextStyle(
                    color: _amountColor(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (account != null)
                  Text(
                    account!.currency.toUpperCase(),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 4: Implement TransactionTable**

```dart
// lib/features/expenses/ui/widgets/transaction_table.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/expenses_models.dart';
import '../../models/transaction_list_out.dart';

class TransactionTable extends StatelessWidget {
  const TransactionTable({
    super.key,
    required this.data,
    required this.accountsById,
    required this.categoriesById,
    required this.selectedIds,
    required this.onToggleRow,
    required this.onToggleAll,
    required this.onEdit,
    required this.onDelete,
    required this.onTap,
  });

  final TransactionListOut data;
  final Map<String, AccountOut> accountsById;
  final Map<String, CategoryOut> categoriesById;
  final Set<String> selectedIds;
  final ValueChanged<String?> onToggleRow;
  final ValueChanged<bool?> onToggleAll;
  final void Function(String) onEdit;
  final void Function(String) onDelete;
  final void Function(String) onTap;

  String _sign(TransactionType t) => switch (t) {
        TransactionType.income => '+',
        TransactionType.expense => '-',
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final allSelected = data.transactions.isNotEmpty &&
        data.transactions.every((t) => selectedIds.contains(t.id));
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('')),
          DataColumn(label: Text('Date')),
          DataColumn(label: Text('Type')),
          DataColumn(label: Text('Comment')),
          DataColumn(label: Text('Category')),
          DataColumn(label: Text('Account')),
          DataColumn(label: Text('Tags')),
          DataColumn(label: Text('Amount'), numeric: true),
          DataColumn(label: Text('')),
        ],
        rows: data.transactions.map((t) {
          final acc = accountsById[t.accountId];
          final cat = categoriesById[t.categoryId ?? ''];
          return DataRow(
            selected: selectedIds.contains(t.id),
            onSelectChanged: (v) => onToggleRow(t.id),
            cells: [
              DataCell(Checkbox(
                value: selectedIds.contains(t.id),
                tristate: true,
                onChanged: (v) => onToggleRow(t.id),
              )),
              DataCell(Text(t.date == null
                  ? '-'
                  : DateFormat.yMd().format(t.date!))),
              DataCell(Text(t.type.name)),
              DataCell(Text(t.comment.isEmpty ? '-' : t.comment,
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
              DataCell(Text(cat?.name ?? '-')),
              DataCell(Text(acc?.name ?? '-')),
              DataCell(Text(
                t.tags.isEmpty
                    ? '-'
                    : t.tags.take(3).map((x) => x.name).join(', ') +
                        (t.tags.length > 3 ? ' +${t.tags.length - 3}' : ''),
              )),
              DataCell(Text(
                  '${_sign(t.type)}${t.amount} ${acc?.currency.toUpperCase() ?? ''}')),
              DataCell(Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () => onEdit(t.id)),
                IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => onDelete(t.id)),
              ])),
            ],
          );
        }).toList(),
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
        // Header select-all behavior is approximated via the first column;
        // tap the header checkbox cell to call onToggleAll.
        sortColumnIndex: null,
        showCheckboxColumn: false,
      ).copyWith(),
    );
  }
}
```

NOTE: implementer — DataTable does not natively expose a select-all header cell; the screen wires it through the `TransactionSelectionBar` instead. Remove `onToggleAll` from the API.

- [ ] **Step 5: Implement TransactionTotalsCard, SelectionBar, Pagination**

Three small widgets; mirror existing `expenses_statistics_screen.dart` patterns. Totals card shows `selected count`, `filtered net (income/expense split)`, and view-mode toggle. Selection bar shows `N selected` + Clear + Delete. Pagination shows `Showing A-B of N`, page size dropdown, Prev/Next.

- [ ] **Step 6: Run all five widget tests**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_list_row_test.dart test/features/expenses/ui/widgets/transaction_table_test.dart test/features/expenses/ui/widgets/transaction_totals_card_test.dart test/features/expenses/ui/widgets/transaction_selection_bar_test.dart test/features/expenses/ui/widgets/transaction_pagination_test.dart`
Expected: PASS.

- [ ] **Step 7: Commit**

```bash
git add lib/features/expenses/ui/widgets/transaction_list_row.dart lib/features/expenses/ui/widgets/transaction_table.dart lib/features/expenses/ui/widgets/transaction_totals_card.dart lib/features/expenses/ui/widgets/transaction_selection_bar.dart lib/features/expenses/ui/widgets/transaction_pagination.dart test/features/expenses/ui/widgets/
git commit -m "feat(expenses): list row, table, totals, selection bar, pagination"
```

---

