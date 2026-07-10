import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:url_launcher/url_launcher.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/image_viewer/image_actions.dart';
import '../../../core/widgets/image_viewer/image_viewer_entry.dart';
import '../../../core/widgets/image_viewer/viewer_image.dart';
import '../../../l10n/app_localizations.dart';
import '../data/expenses_repository.dart';
import '../data/transaction_detail_controller.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';

/// S2 — Transaction detail screen with attachment support.
class ExpensesTransactionDetailScreen extends ConsumerWidget {
  const ExpensesTransactionDetailScreen({
    super.key,
    required this.transactionId,
  });

  final String transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final asyncTx = ref.watch(
      transactionDetailControllerProvider(transactionId),
    );

    return asyncTx.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.expensesTransactionDetailTitle)),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (e, st) => Scaffold(
        appBar: AppBar(title: Text(l10n.expensesTransactionDetailTitle)),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: HoomiSpacing.md),
              Text(l10n.expensesTransactionLoadError),
              const SizedBox(height: HoomiSpacing.md),
              TextButton(
                onPressed: () => ref
                    .read(
                      transactionDetailControllerProvider(
                        transactionId,
                      ).notifier,
                    )
                    .reload(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      data: (tx) => Scaffold(
        appBar: AppBar(
          title: Text(l10n.expensesTransactionDetailTitle),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push(
                AppRoutes.expensesTransactionEdit(transactionId),
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.delete_outline,
                color: Theme.of(context).extension<HoomiColors>()!.danger,
              ),
              onPressed: () => _showDeleteDialog(context, ref, l10n, tx),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: _TransactionDetailBody(transaction: tx),
          ),
        ),
      ),
    );
  }

  Future<void> _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    TransactionOut tx,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.expensesTransactionDeleteTitle),
        content: Text(l10n.expensesTransactionDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.expensesTransactionDeleteCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(
                context,
              ).extension<HoomiColors>()!.danger,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.expensesTransactionDeleteConfirm),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    if (!context.mounted) return;

    try {
      await ref
          .read(transactionListControllerProvider(tx.walletId).notifier)
          .delete(transactionId);
      if (!context.mounted) return;
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionDeletedSuccess)),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionDeleteError)),
      );
    }
  }
}

// ─── Detail Body ──────────────────────────────────────────────────────────────

class _TransactionDetailBody extends StatelessWidget {
  const _TransactionDetailBody({required this.transaction});

  final TransactionOut transaction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final Color amountColor;
    switch (transaction.type) {
      case TransactionType.income:
        amountColor = Colors.green;
      case TransactionType.expense:
        amountColor = Colors.red;
      case TransactionType.transfer:
      case TransactionType.fxTransfer:
        amountColor = Colors.blue;
    }

    final String typeLabel;
    switch (transaction.type) {
      case TransactionType.income:
        typeLabel = l10n.expensesTransactionTypeIncome;
      case TransactionType.expense:
        typeLabel = l10n.expensesTransactionTypeExpense;
      case TransactionType.transfer:
        typeLabel = l10n.expensesTransactionTypeTransfer;
      case TransactionType.fxTransfer:
        typeLabel = l10n.expensesTransactionTypeFxTransfer;
    }

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.xl2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Amount card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            decoration: BoxDecoration(
              color: colors.surfaceAlt,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.expensesTransactionAmountLabel,
                  style: TextStyle(fontSize: 14, color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  NumberFormat('#,##0.00').format(transaction.amount),
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: amountColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          // Type
          _DetailRow(
            icon: Icons.swap_vert_outlined,
            label: l10n.expensesTransactionTypeLabel,
            value: typeLabel,
          ),
          Divider(color: colors.hairlineSoft),
          // Wallet
          _DetailRow(
            icon: Icons.account_balance_wallet_outlined,
            label: l10n.expensesTransactionWalletLabel,
            value: transaction.walletId,
          ),
          // Date
          if (transaction.date != null) ...[
            Divider(color: colors.hairlineSoft),
            _DetailRow(
              icon: Icons.calendar_today_outlined,
              label: l10n.expensesTransactionDateLabel,
              value: DateFormat.yMMMd().format(transaction.date!),
            ),
          ],
          // Category
          if (transaction.categoryId != null) ...[
            Divider(color: colors.hairlineSoft),
            _DetailRow(
              icon: Icons.label_outline,
              label: l10n.expensesTransactionCategoryLabel,
              value: transaction.categoryId!,
            ),
          ],
          // Payee
          if (transaction.payee.isNotEmpty) ...[
            Divider(color: colors.hairlineSoft),
            _DetailRow(
              icon: Icons.person_outline,
              label: l10n.expensesTransactionPayeeLabel,
              value: transaction.payee,
            ),
          ],
          // Notes
          if (transaction.notes.isNotEmpty) ...[
            Divider(color: colors.hairlineSoft),
            _DetailRow(
              icon: Icons.notes_outlined,
              label: l10n.expensesTransactionNotesLabel,
              value: transaction.notes,
            ),
          ],
          // Attachment
          if (transaction.attachmentUrl != null) ...[
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.expensesTransactionAttachmentLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Card(
              clipBehavior: Clip.antiAlias,
              child: _AttachmentWidget(
                transactionId: transaction.id,
                url: transaction.attachmentUrl!,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Attachment Widget ────────────────────────────────────────────────────────

Future<bool> _pushExpenseEdit(
  BuildContext context, {
  required WidgetRef ref,
  required String transactionId,
  required ImageEditResult result,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final repository = ref.read(expensesRepositoryProvider);
  final filename = p.basename(result.croppedFile.path);
  try {
    await repository.uploadAttachment(
      transactionId,
      result.croppedFile.path,
      filename,
    );
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.imageViewerEditSynced)),
    );
    return true;
  } catch (e) {
    printError(e, null, '[ExpensesDetail] replace attachment failed');
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.imageViewerEditSyncFailed)),
    );
    return false;
  }
}

class _AttachmentWidget extends ConsumerWidget {
  const _AttachmentWidget({required this.transactionId, required this.url});

  final String transactionId;
  final String url;

  bool get _isImage {
    final lower = url.toLowerCase().split('?').first;
    return lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.png') ||
        lower.endsWith('.gif') ||
        lower.endsWith('.webp');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (_isImage) {
      return GestureDetector(
        onTap: () => ImageViewer.openOne(
          context,
          image: ViewerImage.url(url, heroTag: 'expense-attachment-$url'),
          onEdit: (result) => _pushExpenseEdit(
            context,
            ref: ref,
            transactionId: transactionId,
            result: result,
          ),
        ),
        child: Hero(
          tag: 'expense-attachment-$url',
          child: Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Padding(
              padding: EdgeInsets.all(HoomiSpacing.lg),
              child: Icon(Icons.broken_image_outlined, size: 48),
            ),
          ),
        ),
      );
    }

    return ListTile(
      leading: const Icon(Icons.attach_file_outlined),
      title: Text(Uri.parse(url).pathSegments.lastOrNull ?? 'Attachment'),
      trailing: TextButton(
        onPressed: () async {
          try {
            await launchUrl(Uri.parse(url));
          } catch (_) {
            // ignore launch errors silently
          }
        },
        child: const Text('Open'),
      ),
    );
  }
}

// ─── Detail Row ───────────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.inkSoft, size: 20),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 14, color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: colors.ink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
