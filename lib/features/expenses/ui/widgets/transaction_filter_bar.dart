import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/transactions_query_controller.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';
import 'transaction_tag_picker.dart';

/// One UI compliant filter control bar for transactions.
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
    this.compactMode = false,
  });

  final TransactionsQueryState state;
  final List<AccountOut> accounts;
  final List<CategoryOut> categories;
  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final bool referenceLoading;
  final TransactionsQueryController controller;
  final bool compactMode;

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

  void _clearSearch() {
    _keyword.clear();
    widget.controller.updateKeyword('');
  }

  /// End is exclusive (next midnight); show the inclusive last day. A
  /// single-day range (e.g. from the calendar) shows just that day.
  String _formatRange(BuildContext context, DateTime start, DateTime end) {
    final fmt = DateFormat.yMd(Localizations.localeOf(context).toString());
    final last = end.subtract(const Duration(days: 1));
    if (!last.isAfter(start)) return fmt.format(start);
    return '${fmt.format(start)} – ${fmt.format(last)}';
  }

  String _typeLabel(TransactionType type, AppLocalizations l10n) =>
      switch (type) {
        TransactionType.modifyBalance =>
          l10n.expensesTransactionTypeModifyBalance,
        TransactionType.income => l10n.expensesTransactionTypeIncome,
        TransactionType.expense => l10n.expensesTransactionTypeExpense,
        TransactionType.transfer => l10n.expensesTransactionTypeTransfer,
      };

  @override
  Widget build(BuildContext context) {
    final q = widget.state.query;
    final l10n = AppLocalizations.of(context)!;
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Search keyword input
        TextField(
          controller: _keyword,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _keyword.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    tooltip: l10n.expensesTransactionsAllClear,
                    onPressed: _clearSearch,
                  )
                : null,
            hintText: l10n.expensesTransactionsAllSearch,
            filled: true,
            fillColor: Theme.of(context).colorScheme.surfaceContainerLow,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                HoomiOneUi.compactThumbnailRadius,
              ),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: 12,
            ),
          ),
          onChanged: _onKeywordChanged,
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Selectors: Account, Category, Type
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: [
            // Account Dropdown
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: widget.compactMode ? double.infinity : 160,
                maxWidth: widget.compactMode ? double.infinity : 220,
              ),
              child: DropdownButtonFormField<String?>(
                initialValue: q.accountId,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.expensesFilterAccountLabel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.compactThumbnailRadius,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                onChanged: widget.referenceLoading
                    ? null
                    : (v) => widget.controller.updateAccount(v),
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(
                      l10n.expensesFilterAccountAll,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ...widget.accounts.map(
                    (a) => DropdownMenuItem(
                      value: a.id,
                      child: Text(a.name, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ],
              ),
            ),

            // Category Dropdown
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: widget.compactMode ? double.infinity : 160,
                maxWidth: widget.compactMode ? double.infinity : 220,
              ),
              child: DropdownButtonFormField<String?>(
                initialValue: q.categoryId,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.expensesFilterCategoryLabel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.compactThumbnailRadius,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                onChanged: widget.referenceLoading
                    ? null
                    : (v) => widget.controller.updateCategory(v),
                items: [
                  DropdownMenuItem<String?>(
                    value: null,
                    child: Text(
                      l10n.expensesFilterCategoryAll,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ...widget.categories.map(
                    (c) => DropdownMenuItem(
                      value: c.id,
                      child: Text(c.name, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ],
              ),
            ),

            // Type Dropdown
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: widget.compactMode ? double.infinity : 140,
                maxWidth: widget.compactMode ? double.infinity : 180,
              ),
              child: DropdownButtonFormField<TransactionType?>(
                initialValue: q.type,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.expensesFilterTypeLabel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.compactThumbnailRadius,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                onChanged: (v) => widget.controller.updateType(v),
                items: [
                  DropdownMenuItem<TransactionType?>(
                    value: null,
                    child: Text(
                      l10n.expensesFilterTypeAll,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ...TransactionType.values.map(
                    (t) => DropdownMenuItem(
                      value: t,
                      child: Text(
                        _typeLabel(t, l10n),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Date Range & Tags Picker
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    HoomiOneUi.compactThumbnailRadius,
                  ),
                ),
              ),
              onPressed: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  // Scheduled / future-dated entries must be filterable too.
                  lastDate: DateTime(2100),
                  initialDateRange: q.startTime != null && q.endTime != null
                      ? DateTimeRange(
                          start: q.startTime!,
                          end: q.endTime!.subtract(const Duration(days: 1)),
                        )
                      : null,
                );
                if (picked != null) {
                  widget.controller.updateDates(
                    start: DateTime(
                      picked.start.year,
                      picked.start.month,
                      picked.start.day,
                    ),
                    end: DateTime(
                      picked.end.year,
                      picked.end.month,
                      picked.end.day + 1,
                    ),
                  );
                }
              },
              icon: const Icon(Icons.calendar_today_outlined, size: 18),
              label: Text(
                q.startTime == null || q.endTime == null
                    ? l10n.expensesFilterDateAll
                    : _formatRange(context, q.startTime!, q.endTime!),
              ),
            ),

            if (q.startTime != null)
              IconButton(
                icon: const Icon(Icons.close, size: 18),
                tooltip: l10n.expensesTransactionsAllClear,
                onPressed: () =>
                    widget.controller.updateDates(start: null, end: null),
              ),

            TransactionTagPicker(
              tags: widget.tags,
              tagGroups: widget.tagGroups,
              selectedIds: q.tagIds,
              mode: q.tagFilterMode,
              onTagsChanged: (ids) =>
                  widget.controller.updateTags(ids, q.tagFilterMode),
              onModeChanged: widget.controller.updateTagMode,
              disabled: widget.referenceLoading,
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),

        // Sort controls & Reset action
        Row(
          children: [
            Text(
              '${l10n.sort}:',
              style: HoomiOneUi.subList(
                context,
              )?.copyWith(color: colors.inkMuted),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            DropdownButton<TransactionSort>(
              value: q.sort,
              onChanged: (v) => widget.controller.updateSort(
                v ?? TransactionSort.date,
                q.sortDir,
              ),
              items: [
                DropdownMenuItem(
                  value: TransactionSort.date,
                  child: Text(l10n.expensesTransactionsAllSortDate),
                ),
                DropdownMenuItem(
                  value: TransactionSort.amount,
                  child: Text(l10n.expensesTransactionsAllSortAmount),
                ),
                DropdownMenuItem(
                  value: TransactionSort.type,
                  child: Text(l10n.expensesTransactionsAllSortType),
                ),
              ],
            ),
            IconButton(
              icon: Icon(
                q.sortDir == TransactionSortDir.asc
                    ? Icons.arrow_upward
                    : Icons.arrow_downward,
                size: 20,
              ),
              tooltip: q.sortDir == TransactionSortDir.asc
                  ? l10n.expensesTransactionsAllSortAsc
                  : l10n.expensesTransactionsAllSortDesc,
              onPressed: () => widget.controller.updateSort(
                q.sort,
                q.sortDir == TransactionSortDir.asc
                    ? TransactionSortDir.desc
                    : TransactionSortDir.asc,
              ),
            ),
            const Spacer(),
            if (widget.state.hasActiveFilters)
              TextButton.icon(
                icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                label: Text(l10n.expensesTransactionsAllReset),
                onPressed: widget.controller.resetFilters,
              ),
          ],
        ),
      ],
    );

    if (widget.compactMode) {
      return content;
    }

    return HoomiOneUiInteractionBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: content,
    );
  }
}
