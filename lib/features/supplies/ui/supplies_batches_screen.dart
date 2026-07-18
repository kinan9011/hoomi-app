import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/pantry/widgets/pantry_batch_card.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/supplies_batches_controller.dart';
import '../models/supplies_models.dart';

class SuppliesBatchesScreen extends ConsumerWidget {
  const SuppliesBatchesScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(suppliesBatchesControllerProvider(itemId));
    final controller = ref.read(
      suppliesBatchesControllerProvider(itemId).notifier,
    );

    if (state.status == SuppliesBatchesStatus.loading &&
        state.batches.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.pantryBatchesLoading,
            semanticsLabel: l10n.pantryBatchesLoading,
          ),
        ),
      );
    }

    if (state.status == SuppliesBatchesStatus.failure &&
        state.batches.isEmpty) {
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

    if (state.status == SuppliesBatchesStatus.empty) {
      return _buildEmptyState(context, colors, l10n, controller);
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
                    return PantryBatchCard(
                      batch: batch,
                      unitName: '',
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

  Widget _buildEmptyState(
    BuildContext context,
    HoomiColors colors,
    AppLocalizations l10n,
    SuppliesBatchesController controller,
  ) {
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
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.pantryBatchesEmptyTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.pantryBatchesEmptyBody,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: HoomiSpacing.lg),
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

  void _openAddSheet(
    BuildContext context,
    SuppliesBatchesController controller,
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
              mode: PantryBatchFormMode.addBatch,
              kind: PantryBatchKind.supplies,
              onBatchSubmit: (food, supplies) async {
                await controllerRef.addBatch(supplies!);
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
    SuppliesBatchesController controller,
    SupplyItemBatchOut batch,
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
              kind: PantryBatchKind.supplies,
              initialBatch: batch,
              onBatchSubmit: (food, supplies) async {
                final create = supplies!;
                await controllerRef.updateBatch(
                  batch.id,
                  SupplyItemBatchUpdate(
                    quantity: create.quantity,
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
    SuppliesBatchesController controller,
    SupplyItemBatchOut batch,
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
