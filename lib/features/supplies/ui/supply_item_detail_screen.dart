import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/widgets/pantry_batch_card.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/supplies_detail_controller.dart';
import '../models/supplies_models.dart';

class SupplyItemDetailScreen extends ConsumerWidget {
  const SupplyItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(suppliesDetailControllerProvider(itemId));
    final controller =
        ref.read(suppliesDetailControllerProvider(itemId).notifier);

    // ref.listen for delete success navigation
    ref.listen(
      suppliesDetailControllerProvider(itemId).select((s) => s.deleteStatus),
      (prev, next) {
        if (next == SuppliesMutationStatus.success) {
          controller.clearDeleteFeedback();
          if (context.mounted) {
            context.pop();
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantrySuppliesDeleteSuccess)),
              );
          }
        }
      },
    );

    // State guard cascade
    if (state.status == SuppliesDetailStatus.loading && state.detail == null) {
      return Scaffold(
        body: LoadingView(
          message: l10n.pantrySuppliesDetailLoading,
          semanticsLabel: l10n.pantrySuppliesDetailLoading,
        ),
      );
    }

    if (state.status == SuppliesDetailStatus.notFound) {
      return Scaffold(
        body: Center(
          child: EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.pantrySuppliesDetailNotFound,
            subtitle: l10n.pantrySuppliesDetailNotFoundBody,
            action: FilledButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(l10n.pantrySuppliesDetailGoBack),
            ),
          ),
        ),
      );
    }

    if (state.status == SuppliesDetailStatus.failure && state.detail == null) {
      return Scaffold(
        body: ErrorView(
          message: l10n.pantrySuppliesDetailError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
      );
    }

    final item = state.detail!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          item.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          PopupMenuButton<String>(
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: colors.danger),
                  title: Text(
                    l10n.pantrySuppliesDeleteItemMenu,
                    style: TextStyle(color: colors.danger),
                  ),
                  dense: true,
                ),
              ),
            ],
            onSelected: (v) {
              if (v == 'delete') _showDeleteSheet(context, ref, l10n);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderCard(context, item, colors),
              const SizedBox(height: HoomiSpacing.md),
              SectionHeader(
                label: l10n.pantrySuppliesDetailBatchesSection,
                actionLabel: l10n.pantrySuppliesDetailAddBatch,
                onAction: () => _showRestockSheet(context, ref, l10n, item),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              if (item.batches.isEmpty)
                Text(
                  l10n.pantrySuppliesDetailNoBatches,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: colors.inkMuted),
                )
              else
                ...item.batches.map(
                  (b) => Padding(
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                    child: PantryBatchCard(
                      batch: b,
                      unitName: item.unit.name,
                      onEdit: () =>
                          _showEditBatchSheet(context, ref, l10n, item, b),
                      onDelete: () =>
                          _showDeleteBatchSheet(context, ref, l10n, b.id),
                    ),
                  ),
                ),
              const SizedBox(height: HoomiSpacing.xl2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(
    BuildContext context,
    SupplyItemOut item,
    HoomiColors colors,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final isLowStock = item.quantity < item.lowStockThreshold;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (item.category != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: HoomiSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceAlt,
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusXs),
                    ),
                    child: Text(
                      item.category!.name,
                      style:
                          textTheme.labelSmall?.copyWith(color: colors.inkSoft),
                    ),
                  )
                else
                  const SizedBox.shrink(),
                const Spacer(),
                Text(
                  '${item.quantity} ${item.unit.name}',
                  style: textTheme.titleMedium,
                ),
              ],
            ),
            if (isLowStock) ...[
              const SizedBox(height: HoomiSpacing.xs),
              _lowStockChip(context, colors),
            ],
            if (item.description.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(item.description, style: textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }

  Widget _lowStockChip(BuildContext context, HoomiColors colors) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        l10n.pantrySuppliesLowStockChip,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: colors.warning,
        ),
      ),
    );
  }

  // ─── Sheet helpers ────────────────────────────────────────────────────────────

  void _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.pantrySuppliesDeleteItemTitle,
        description: l10n.pantrySuppliesDeleteItemDescription,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.pantrySuppliesDetailGoBack,
        onConfirm: () {
          // ConfirmDeleteSheet pops internally before calling onConfirm.
          // Navigation after delete is handled by ref.listen above.
          ref
              .read(suppliesDetailControllerProvider(itemId).notifier)
              .deleteItem();
        },
      ),
    );
  }

  void _showRestockSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    SupplyItemOut item,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _RestockSheetWrapper(itemId: item.id, unitName: item.unit.name),
    );
  }

  void _showEditBatchSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    SupplyItemOut item,
    SupplyItemBatchOut batch,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _EditBatchSheetWrapper(
        itemId: item.id,
        unitName: item.unit.name,
        batch: batch,
      ),
    );
  }

  void _showDeleteBatchSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String batchId,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.pantryBatchDeleteTitle,
        description: l10n.pantryBatchDeleteDescription,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.pantrySuppliesDetailGoBack,
        onConfirm: () {
          // Sheet pops itself before calling onConfirm.
          ref
              .read(suppliesDetailControllerProvider(itemId).notifier)
              .deleteBatch(batchId)
              .then((_) {
            if (context.mounted) {
              ScaffoldMessenger.of(context)
                ..clearSnackBars()
                ..showSnackBar(
                  SnackBar(content: Text(l10n.pantryBatchDeleteSuccess)),
                );
            }
          });
        },
      ),
    );
  }
}

// ─── Restock Sheet Wrapper ────────────────────────────────────────────────────

/// Private wrapper that re-attaches to Riverpod from inside a modal bottom
/// sheet builder context, which is detached from the widget tree's ProviderScope.
class _RestockSheetWrapper extends ConsumerWidget {
  const _RestockSheetWrapper({
    required this.itemId,
    required this.unitName,
  });

  final String itemId;
  final String unitName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller =
        ref.read(suppliesDetailControllerProvider(itemId).notifier);

    return PantryBatchFormSheet(
      mode: PantryBatchFormMode.restock,
      onRestockSubmit: (request) async {
        await controller.restockItem(request);
        if (!context.mounted) return;
        final state = ref.read(suppliesDetailControllerProvider(itemId));
        if (state.restockStatus == SuppliesMutationStatus.success) {
          controller.clearRestockFeedback();
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.pantrySuppliesRestockSuccess)),
            );
        } else {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.pantrySuppliesRestockError)),
            );
        }
      },
      onBatchSubmit: (food, supplies) async {},
    );
  }
}

// ─── Edit Batch Sheet Wrapper ─────────────────────────────────────────────────

/// Private wrapper that re-attaches to Riverpod from inside a modal bottom
/// sheet builder context for batch editing.
class _EditBatchSheetWrapper extends ConsumerWidget {
  const _EditBatchSheetWrapper({
    required this.itemId,
    required this.unitName,
    required this.batch,
  });

  final String itemId;
  final String unitName;
  final SupplyItemBatchOut batch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller =
        ref.read(suppliesDetailControllerProvider(itemId).notifier);

    return PantryBatchFormSheet(
      mode: PantryBatchFormMode.editBatch,
      initialBatch: batch,
      onBatchSubmit: (food, supplies) async {
        final req = supplies!;
        await controller.updateBatch(
          batch.id,
          SupplyItemBatchUpdate(
            quantity: req.quantity,
            price: req.price,
            notes: req.notes,
            purchaseDate: req.purchaseDate,
            batchNumber: req.batchNumber,
            lotNumber: req.lotNumber,
            manufacturer: req.manufacturer,
          ),
        );
        if (!context.mounted) return;
        final state = ref.read(suppliesDetailControllerProvider(itemId));
        if (state.batchStatus == SuppliesMutationStatus.success) {
          controller.clearBatchFeedback();
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.pantryBatchFormEditTitle)),
            );
        } else {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.pantrySuppliesDetailError)),
            );
        }
      },
    );
  }
}
