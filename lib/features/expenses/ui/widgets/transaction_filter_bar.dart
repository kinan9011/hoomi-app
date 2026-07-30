import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';
import '../../data/transactions_query_controller.dart';
import 'transaction_tag_picker.dart';

class TransactionFilterBar extends StatefulWidget {
  const TransactionFilterBar({
    super.key,
    required this.state,
    required this.accounts,
    required this.categories,
    required this.tags,
    required this.tagGroups,
    required this.referenceLoading,
    required this.controller,
  });

  final TransactionsQueryState state;
  final List<AccountOut> accounts;
  final List<CategoryOut> categories;
  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final bool referenceLoading;
  final TransactionsQueryController controller;

  @override
  State<TransactionFilterBar> createState() => _TransactionFilterBarState();
}

class _TransactionFilterBarState extends State<TransactionFilterBar> {
  late final TextEditingController _keyword;
  Timer? _keywordDebounce;

  @override
  void initState() {
    super.initState();
    _keyword = TextEditingController(text: widget.state.query.keyword ?? '');
  }

  @override
  void didUpdateWidget(covariant TransactionFilterBar old) {
    super.didUpdateWidget(old);
    if (widget.state.query.keyword != _keyword.text) {
      _keywordDebounce?.cancel();
      _keyword.text = widget.state.query.keyword ?? '';
    }
  }

  @override
  void dispose() {
    _keywordDebounce?.cancel();
    _keyword.dispose();
    super.dispose();
  }

  void _onKeywordChanged(String value) {
    _keywordDebounce?.cancel();
    _keywordDebounce = Timer(const Duration(milliseconds: 300), () {
      widget.controller.updateKeyword(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.state.query;
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Expanded(
              child: TextField(
                controller: _keyword,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l10n.expensesTransactionsAllSearch,
                  border: const OutlineInputBorder(),
                ),
                onChanged: _onKeywordChanged,
              ),
            ),
            const SizedBox(width: 8),
            DropdownButton<String?>(
              value: q.accountId,
              hint: const Text('Account'),
              onChanged: widget.referenceLoading
                  ? null
                  : (v) => widget.controller.updateAccount(v),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('All accounts')),
                ...widget.accounts.map((a) => DropdownMenuItem(
                      value: a.id,
                      child: Text(a.name, overflow: TextOverflow.ellipsis),
                    )),
              ],
            ),
            const SizedBox(width: 8),
            DropdownButton<String?>(
              value: q.categoryId,
              hint: const Text('Category'),
              onChanged: widget.referenceLoading
                  ? null
                  : (v) => widget.controller.updateCategory(v),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('All categories')),
                ...widget.categories.map((c) => DropdownMenuItem(
                      value: c.id,
                      child: Text(c.name, overflow: TextOverflow.ellipsis),
                    )),
              ],
            ),
            const SizedBox(width: 8),
            DropdownButton<TransactionType?>(
              value: q.type,
              hint: const Text('Type'),
              onChanged: (v) => widget.controller.updateType(v),
              items: const [
                DropdownMenuItem<TransactionType?>(value: null, child: Text('All')),
                DropdownMenuItem(value: TransactionType.modifyBalance, child: Text('Modify balance')),
                DropdownMenuItem(value: TransactionType.income, child: Text('Income')),
                DropdownMenuItem(value: TransactionType.expense, child: Text('Expense')),
                DropdownMenuItem(value: TransactionType.transfer, child: Text('Transfer')),
              ],
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now().add(const Duration(days: 1)),
                  initialDateRange: q.startTime != null && q.endTime != null
                      ? DateTimeRange(start: q.startTime!, end: q.endTime!.subtract(const Duration(days: 1)))
                      : null,
                );
                if (picked != null) {
                  widget.controller.updateDates(
                    start: DateTime(picked.start.year, picked.start.month, picked.start.day),
                    end: DateTime(picked.end.year, picked.end.month, picked.end.day + 1),
                  );
                }
              },
              icon: const Icon(Icons.calendar_today, size: 16),
              label: Text(
                q.startTime == null
                    ? 'All dates'
                    : '${DateFormat.yMd().format(q.startTime!)} → ${DateFormat.yMd().format(q.endTime!.subtract(const Duration(days: 1)))}',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TransactionTagPicker(
                tags: widget.tags,
                tagGroups: widget.tagGroups,
                selectedIds: q.tagIds,
                mode: q.tagFilterMode,
                onTagsChanged: (ids) =>
                    widget.controller.updateTags(ids, q.tagFilterMode),
                onModeChanged: widget.controller.updateTagMode,
                disabled: widget.referenceLoading,
              ),
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            DropdownButton<TransactionSort>(
              value: q.sort,
              onChanged: (v) =>
                  widget.controller.updateSort(v ?? TransactionSort.date, q.sortDir),
              items: [
                DropdownMenuItem(
                    value: TransactionSort.date,
                    child: Text(l10n.expensesTransactionsAllSortDate)),
                DropdownMenuItem(
                    value: TransactionSort.amount,
                    child: Text(l10n.expensesTransactionsAllSortAmount)),
                DropdownMenuItem(
                    value: TransactionSort.type,
                    child: Text(l10n.expensesTransactionsAllSortType)),
              ],
            ),
            IconButton(
              icon: Icon(q.sortDir == TransactionSortDir.asc
                  ? Icons.arrow_upward
                  : Icons.arrow_downward),
              tooltip: q.sortDir == TransactionSortDir.asc
                  ? l10n.expensesTransactionsAllSortAsc
                  : l10n.expensesTransactionsAllSortDesc,
              onPressed: () => widget.controller.updateSort(
                  q.sort,
                  q.sortDir == TransactionSortDir.asc
                      ? TransactionSortDir.desc
                      : TransactionSortDir.asc),
            ),
            const Spacer(),
            IconButton(
              tooltip: l10n.expensesTransactionsAllReset,
              icon: const Icon(Icons.filter_alt_off),
              onPressed: widget.state.hasActiveFilters
                  ? widget.controller.resetFilters
                  : null,
            ),
          ]),
        ],
      ),
    );
  }
}
