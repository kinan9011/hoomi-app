import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/event_list_controller.dart';
import '../data/expenses_repository.dart';
import '../data/transaction_list_controller.dart';
import '../data/wallet_list_controller.dart';
import '../models/expenses_models.dart';

/// Finance event detail screen with linked transactions and TransactionPickerSheet.
///
/// T-83-12: alreadyLinked Set filters out already-linked transactions from picker.
class ExpensesEventDetailScreen extends ConsumerStatefulWidget {
  const ExpensesEventDetailScreen({super.key, required this.eventId});

  final String eventId;

  @override
  ConsumerState<ExpensesEventDetailScreen> createState() =>
      _ExpensesEventDetailScreenState();
}

class _ExpensesEventDetailScreenState
    extends ConsumerState<ExpensesEventDetailScreen> {
  List<TransactionOut> _linkedTransactions = [];
  bool _loadingLinked = true;

  @override
  void initState() {
    super.initState();
    _loadLinkedTransactions();
  }

  Future<void> _loadLinkedTransactions() async {
    setState(() => _loadingLinked = true);
    try {
      final repository = ref.read(expensesRepositoryProvider);
      final transactions = await repository.fetchEventTransactions(
        widget.eventId,
      );
      if (!mounted) return;
      setState(() {
        _linkedTransactions = transactions;
        _loadingLinked = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingLinked = false);
    }
  }

  Future<void> _unlink(String txId) async {
    try {
      await ref
          .read(eventListControllerProvider.notifier)
          .unlinkTransaction(widget.eventId, txId);
      if (!mounted) return;
      setState(() {
        _linkedTransactions = _linkedTransactions
            .where((t) => t.id != txId)
            .toList(growable: false);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.expensesEventUnlinkSuccess,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.expensesEventUnlinkError),
        ),
      );
    }
  }

  Future<void> _openTransactionPicker() async {
    final alreadyLinked = _linkedTransactions.map((t) => t.id).toSet();
    // T-83-12: pass alreadyLinked so picker excludes them.
    final selected = await showModalBottomSheet<List<String>?>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => _TransactionPickerSheet(alreadyLinked: alreadyLinked),
    );

    if (!mounted) return;
    if (selected == null || selected.isEmpty) return;

    try {
      for (final txId in selected) {
        await ref
            .read(eventListControllerProvider.notifier)
            .linkTransaction(widget.eventId, txId);
      }
      if (!mounted) return;
      await _loadLinkedTransactions();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.expensesEventLinkSuccess),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.expensesEventLinkError),
        ),
      );
    }
  }

  String _formatDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final event = ref.watch(
      eventListControllerProvider.select(
        (s) => s.events.where((e) => e.id == widget.eventId).firstOrNull,
      ),
    );

    if (event == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.expensesEventTitle)),
        body: Center(
          child: Text(
            l10n.expensesEventListLoadError,
            style: TextStyle(color: colors.inkMuted),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(event.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.expensesEventEditTitle,
            onPressed: () => context.push(AppRoutes.eventEdit(widget.eventId)),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: colors.danger),
            tooltip: l10n.expensesEventDeleteTitle,
            onPressed: () => _showDeleteSheet(context, l10n, colors),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add_link),
        label: Text(l10n.expensesEventLinkTransactionsTitle),
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: _openTransactionPicker,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.lg,
            HoomiSpacing.md,
            HoomiSpacing.xl2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Summary card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.expensesEventTotalSpendLabel,
                            style: TextStyle(
                              fontSize: 14,
                              color: colors.inkMuted,
                            ),
                          ),
                          Text(
                            event.totalSpend.toStringAsFixed(2),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: colors.ink,
                            ),
                          ),
                        ],
                      ),
                      if (event.startDate != null || event.endDate != null) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        Divider(color: colors.hairlineSoft),
                        const SizedBox(height: HoomiSpacing.sm),
                        Row(
                          children: [
                            Icon(
                              Icons.date_range_outlined,
                              size: 16,
                              color: colors.inkSoft,
                            ),
                            const SizedBox(width: HoomiSpacing.sm),
                            Text(
                              [
                                if (event.startDate != null)
                                  _formatDate(event.startDate!),
                                if (event.endDate != null)
                                  _formatDate(event.endDate!),
                              ].join(' – '),
                              style: TextStyle(
                                fontSize: 13,
                                color: colors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (event.description.isNotEmpty) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        Divider(color: colors.hairlineSoft),
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          event.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: colors.inkMuted,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.xl),
              // Linked transactions section header
              Text(
                l10n.expensesEventLinkedTransactionsLabel,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              // Loading indicator
              if (_loadingLinked)
                const LinearProgressIndicator()
              else if (_linkedTransactions.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.md,
                  ),
                  child: Text(
                    l10n.expensesEventLinkedTransactionsEmpty,
                    style: TextStyle(fontSize: 14, color: colors.inkMuted),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _linkedTransactions.length,
                  separatorBuilder: (context, index) =>
                      Divider(color: colors.hairlineSoft),
                  itemBuilder: (context, i) {
                    final tx = _linkedTransactions[i];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${tx.type.name.toUpperCase()} — ${tx.amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: colors.ink,
                        ),
                      ),
                      subtitle: Text(
                        tx.payee.isNotEmpty
                            ? tx.payee
                            : tx.date != null
                            ? _formatDate(tx.date!)
                            : tx.categoryId ?? '',
                        style: TextStyle(fontSize: 13, color: colors.inkMuted),
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.link_off, color: colors.danger),
                        tooltip: l10n.expensesEventUnlinkSuccess,
                        onPressed: () => _unlink(tx.id),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteSheet(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.expensesEventDeleteTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesEventDeleteBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: colors.danger),
                onPressed: () async {
                  Navigator.pop(context);
                  try {
                    await ref
                        .read(eventListControllerProvider.notifier)
                        .delete(widget.eventId);
                    if (!context.mounted) return;
                    context.pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.expensesEventDeletedSuccess)),
                    );
                  } catch (_) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.expensesEventDeleteError)),
                    );
                  }
                },
                child: Text(l10n.expensesEventDeleteConfirm),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }
}

// ─── Transaction Picker Sheet ─────────────────────────────────────────────────

/// Multi-select bottom sheet for linking transactions to a finance event.
///
/// T-83-12: alreadyLinked filters already-linked txIds from the picker list.
class _TransactionPickerSheet extends ConsumerStatefulWidget {
  const _TransactionPickerSheet({required this.alreadyLinked});

  /// IDs of transactions already linked to the event — excluded from picker.
  final Set<String> alreadyLinked;

  @override
  ConsumerState<_TransactionPickerSheet> createState() =>
      _TransactionPickerSheetState();
}

class _TransactionPickerSheetState
    extends ConsumerState<_TransactionPickerSheet> {
  Set<String> _selected = {};

  String _formatDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // Load all wallets so we can load transactions for each.
    final walletsState = ref.watch(walletListControllerProvider);
    final wallets = walletsState.wallets;

    // Build a flat list of all transactions across all wallets,
    // excluding already-linked ones (T-83-12).
    final List<TransactionOut> allTransactions = [];
    for (final wallet in wallets) {
      final txState = ref.watch(transactionListControllerProvider(wallet.id));
      for (final tx in txState.transactions) {
        if (!widget.alreadyLinked.contains(tx.id)) {
          allTransactions.add(tx);
        }
      }
    }

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (context2, scrollController) {
        return Column(
          children: [
            // Handle
            Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.sm),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.hairlineSoft,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            // Header row
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.expensesEventLinkTransactionsTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context, _selected.toList()),
                    child: Text(l10n.expensesEventLinkTransactionsDone),
                  ),
                ],
              ),
            ),
            Divider(color: colors.hairlineSoft, height: 1),
            // Body
            Expanded(
              child: allTransactions.isEmpty
                  ? Center(
                      child: Text(
                        l10n.expensesTransactionListEmpty,
                        style: TextStyle(fontSize: 14, color: colors.inkMuted),
                      ),
                    )
                  : ListView.separated(
                      controller: scrollController,
                      itemCount: allTransactions.length,
                      separatorBuilder: (context, index) =>
                          Divider(color: colors.hairlineSoft, height: 1),
                      itemBuilder: (context, i) {
                        final tx = allTransactions[i];
                        final isChecked = _selected.contains(tx.id);
                        return CheckboxListTile(
                          value: isChecked,
                          onChanged: (_) {
                            setState(() {
                              if (isChecked) {
                                _selected = Set.from(_selected)..remove(tx.id);
                              } else {
                                _selected = Set.from(_selected)..add(tx.id);
                              }
                            });
                          },
                          title: Text(
                            '${tx.type.name.toUpperCase()} — '
                            '${tx.amount.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: colors.ink,
                            ),
                          ),
                          subtitle: Text(
                            [
                              if (tx.payee.isNotEmpty) tx.payee,
                              if (tx.date != null) _formatDate(tx.date!),
                            ].join(' · '),
                            style: TextStyle(
                              fontSize: 13,
                              color: colors.inkMuted,
                            ),
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
