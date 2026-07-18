import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/food_batches_controller.dart';
import '../models/food_models.dart';

class FoodBatchesScreen extends ConsumerWidget {
  const FoodBatchesScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(foodBatchesControllerProvider(itemId));
    final controller = ref.read(foodBatchesControllerProvider(itemId).notifier);

    if (state.status == FoodBatchesStatus.loading && state.batches.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.pantryBatchesLoading,
            semanticsLabel: l10n.pantryBatchesLoading,
          ),
        ),
      );
    }

    if (state.status == FoodBatchesStatus.failure && state.batches.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.pantryBatchesError,
            retryLabel: l10n.retry,
            onRetry: controller.load,
          ),
        ),
      );
    }

    if (state.status == FoodBatchesStatus.empty) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 64,
                    color: colors.inkMuted,
                  ),
                  SizedBox(height: HoomiSpacing.md),
                  Text(
                    l10n.pantryBatchesEmptyTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: HoomiSpacing.sm),
                  Text(
                    l10n.pantryBatchesEmptyBody,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: HoomiSpacing.lg),
                  FilledButton(
                    onPressed: () => _openAddSheet(context, controller),
                    child: Text(l10n.pantryBatchesEmptyCta),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverAppBar.large(
                title: Text(
                  l10n.pantryBatchesTitle,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: colors.ink,
                  ),
                ),
                pinned: true,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.add),
                    tooltip: l10n.pantryBatchesEmptyCta,
                    onPressed: () => _openAddSheet(context, controller),
                  ),
                ],
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.lg,
                  HoomiSpacing.md,
                  HoomiSpacing.lg,
                  HoomiSpacing.xl,
                ),
                sliver: SliverList.separated(
                  itemCount: state.batches.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: HoomiSpacing.md),
                  itemBuilder: (context, index) {
                    final batch = state.batches[index];
                    return _BatchTile(
                      batch: batch,
                      onEdit: () => _openEditSheet(context, controller, batch),
                      onDelete: () => _confirmDelete(context, controller, batch),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openAddSheet(BuildContext context, FoodBatchesController controller) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetCtx) {
        final controllerRef = controller;
        return Consumer(
          builder: (context, ref, _) {
            return PantryBatchFormSheet(
              mode: PantryBatchFormMode.addBatch,
              kind: PantryBatchKind.food,
              onBatchSubmit: (food, supplies) async {
                await controllerRef.addBatch(food!);
                if (!context.mounted) return;
                Navigator.of(sheetCtx).pop();
              },
              onRestockSubmit: null,
            );
          },
        );
      },
    );
  }

  void _openEditSheet(
    BuildContext context,
    FoodBatchesController controller,
    FoodItemBatchOut batch,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetCtx) {
        final controllerRef = controller;
        return Consumer(
          builder: (context, ref, _) {
            return PantryBatchFormSheet(
              mode: PantryBatchFormMode.editBatch,
              kind: PantryBatchKind.food,
              initialBatch: batch,
              onBatchSubmit: (food, supplies) async {
                final create = food!;
                await controllerRef.updateBatch(
                  batch.id,
                  FoodItemBatchUpdate(
                    quantity: create.quantity,
                    expiryDate: create.expiryDate,
                    price: create.price,
                    batchNumber: create.batchNumber,
                    lotNumber: create.lotNumber,
                    manufacturer: create.manufacturer,
                    purchaseDate: create.purchaseDate,
                    notes: create.notes,
                  ),
                );
                if (!context.mounted) return;
                Navigator.of(sheetCtx).pop();
              },
              onRestockSubmit: null,
            );
          },
        );
      },
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    FoodBatchesController controller,
    FoodItemBatchOut batch,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.pantryBatchDeleteTitle),
        content: Text(l10n.pantryBatchDeleteDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.deleteBatch(batch.id);
    }
  }
}

class _BatchTile extends StatelessWidget {
  const _BatchTile({
    required this.batch,
    required this.onEdit,
    required this.onDelete,
  });

  final FoodItemBatchOut batch;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  batch.batchNumber.isEmpty
                      ? 'Batch ${batch.id.substring(batch.id.length.clamp(0, 6))}'
                      : batch.batchNumber,
                  style: textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                icon: Icon(Icons.edit_outlined, color: colors.accent),
                tooltip: AppLocalizations.of(context)!.pantryBatchEditAction,
                onPressed: onEdit,
              ),
              IconButton(
                icon: Icon(Icons.delete_outline, color: colors.danger),
                tooltip: AppLocalizations.of(context)!.pantryBatchDeleteAction,
                onPressed: onDelete,
              ),
            ],
          ),
          if (batch.lotNumber.isNotEmpty || batch.manufacturer.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              [
                if (batch.lotNumber.isNotEmpty)
                  '${AppLocalizations.of(context)!.pantryBatchLotLabel} ${batch.lotNumber}',
                if (batch.manufacturer.isNotEmpty)
                  '${AppLocalizations.of(context)!.pantryBatchManufacturerLabel} ${batch.manufacturer}',
              ].join(' • '),
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          ],
          if (batch.expiryDate != null || batch.price != null) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Row(
              children: [
                if (batch.expiryDate != null)
                  _buildExpiryChip(context, batch.expiryDate!),
                if (batch.expiryDate != null && batch.price != null)
                  const SizedBox(width: HoomiSpacing.sm),
                if (batch.price != null)
                  Text(
                    '${AppLocalizations.of(context)!.pantryBatchPriceLabel}: ${batch.price}',
                    style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
                  ),
              ],
            ),
          ],
          if (batch.notes.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              batch.notes,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
          ],
        ],
      ),
    );
  }
}

Widget _buildExpiryChip(BuildContext context, DateTime expiryDate) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  final today = DateUtils.dateOnly(DateTime.now());
  final expiry = DateUtils.dateOnly(expiryDate);
  final daysUntilExpiry = expiry.difference(today).inDays;
  final String label;
  final Color bg;
  if (daysUntilExpiry < 0) {
    label = 'Expired';
    bg = colors.danger;
  } else if (daysUntilExpiry <= 7) {
    label = 'Expires in ${daysUntilExpiry}d';
    bg = colors.warning;
  } else {
    label = 'Expires ${expiryDate.month}/${expiryDate.day}';
    bg = colors.success;
  }
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: HoomiSpacing.sm,
      vertical: HoomiSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: bg.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
    ),
    child: Text(
      label,
      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: bg),
    ),
  );
}
