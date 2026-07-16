import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/widgets/pantry_batch_card.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/routing/app_router.dart';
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

    // ref.listen for consume feedback
    ref.listen(
      suppliesDetailControllerProvider(itemId).select((s) => s.consumeStatus),
      (prev, next) {
        if (next == SuppliesMutationStatus.success) {
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantrySuppliesConsumeSuccess)),
              );
          }
        } else if (next == SuppliesMutationStatus.failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantrySuppliesConsumeError)),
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
                value: 'edit',
                child: ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l10n.pantrySuppliesEditItemMenu),
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: colors.danger),
                  title: Text(
                    l10n.pantrySuppliesDeleteItemMenu,
                    style: TextStyle(color: colors.danger),
                  ),
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
            onSelected: (v) {
              if (v == 'edit') {
                context.push(Routes.pantrySuppliesEdit_(id: itemId), extra: item);
              } else if (v == 'delete') {
                _showDeleteSheet(context, ref, l10n);
              }
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: RefreshIndicator(
            onRefresh: controller.refresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildHeaderCard(
                        context,
                        item,
                        colors,
                        l10n,
                        state,
                        (qty) async {
                          final consumeController = controller;
                          final ok = await consumeController.consumeItem(
                            SupplyConsumeRequest(quantity: qty),
                          );
                          return ok;
                        },
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                    ]),
                  ),
                ),
                if (item.batches.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
                      child: Text(
                        l10n.pantrySuppliesDetailNoBatches,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: colors.inkMuted),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final b = item.batches[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                            child: PantryBatchCard(
                              batch: b,
                              unitName: item.unit.name,
                              onEdit: () =>
                                  _showEditBatchSheet(context, ref, l10n, item, b),
                              onDelete: () =>
                                  _showDeleteBatchSheet(context, ref, l10n, b.id),
                            ),
                          );
                        },
                        childCount: item.batches.length,
                      ),
                    ),
                  ),
                const SliverToBoxAdapter(
                  child: SizedBox(height: HoomiSpacing.xl2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(
    BuildContext context,
    SupplyItemOut item,
    HoomiColors colors,
    AppLocalizations l10n,
    SuppliesDetailState state,
    Future<bool> Function(num qty) onConsume,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final isLowStock = item.quantity < item.lowStockThreshold;

    return Card(
      elevation: 0,
      color: colors.surfaceAlt.withValues(alpha: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(
          color: isLowStock ? colors.warning.withValues(alpha: 0.3) : colors.inkMuted.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.category != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: HoomiSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                      border: Border.all(color: colors.inkMuted.withValues(alpha: 0.2)),
                    ),
                    child: Text(
                      item.category!.name,
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.inkSoft,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      l10n.pantrySuppliesTotalStock,
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${item.quantity} ${item.unit.name}',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isLowStock ? colors.warning : colors.ink,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (isLowStock) ...[
              const SizedBox(height: HoomiSpacing.sm),
              _lowStockChip(context, colors, l10n),
            ],
            const SizedBox(height: HoomiSpacing.md),
            _Stepper(
              mode: _StepperMode.restock,
              available: item.quantity,
              isSubmitting: state.restockStatus ==
                  SuppliesMutationStatus.submitting,
              onSubmit: (qty) async {
                _showRestockSheet(
                  context,
                  l10n,
                  item,
                  initialQuantity: qty,
                );
                return true;
              },
            ),
            if (item.quantity > 0) ...[
              const SizedBox(height: HoomiSpacing.md),
              _Stepper(
                mode: _StepperMode.consume,
                available: item.quantity,
                isSubmitting: state.consumeStatus ==
                    SuppliesMutationStatus.submitting,
                onSubmit: onConsume,
              ),
            ],
            if (item.description.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                item.description,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _lowStockChip(BuildContext context, HoomiColors colors, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        border: Border.all(
          color: colors.warning.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: 16,
            color: colors.warning,
          ),
          const SizedBox(width: HoomiSpacing.xs),
          Text(
            l10n.pantrySuppliesLowStockChip,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: colors.warning,
            ),
          ),
        ],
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
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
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
          ref
              .read(suppliesDetailControllerProvider(itemId).notifier)
              .deleteItem();
        },
      ),
    );
  }

  void _showRestockSheet(
    BuildContext context,
    AppLocalizations l10n,
    SupplyItemOut item, {
    num? initialQuantity,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _RestockSheetWrapper(
        itemId: item.id,
        unitName: item.unit.name,
        initialQuantity: initialQuantity,
      ),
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
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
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
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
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

class _RestockSheetWrapper extends ConsumerWidget {
  const _RestockSheetWrapper({
    required this.itemId,
    required this.unitName,
    this.initialQuantity,
  });

  final String itemId;
  final String unitName;
  final num? initialQuantity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller =
        ref.read(suppliesDetailControllerProvider(itemId).notifier);

    ref.listen(
      suppliesDetailControllerProvider(itemId).select((s) => s.restockStatus),
      (prev, next) {
        if (next == SuppliesMutationStatus.success) {
          controller.clearRestockFeedback();
          if (context.mounted) {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantrySuppliesRestockSuccess)),
              );
          }
        } else if (next == SuppliesMutationStatus.failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantrySuppliesRestockError)),
              );
          }
        }
      },
    );

    return PantryBatchFormSheet(
      mode: PantryBatchFormMode.restock,
      initialQuantity: initialQuantity,
      onRestockSubmit: (request) async {
        await controller.restockItem(request);
      },
      onBatchSubmit: (food, supplies) async {},
    );
  }
}

// ─── Edit Batch Sheet Wrapper ─────────────────────────────────────────────────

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

    ref.listen(
      suppliesDetailControllerProvider(itemId).select((s) => s.batchStatus),
      (prev, next) {
        if (next == SuppliesMutationStatus.success) {
          controller.clearBatchFeedback();
          if (context.mounted) {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantryBatchFormEditTitle)),
              );
          }
        } else if (next == SuppliesMutationStatus.failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantrySuppliesDetailError)),
              );
          }
        }
      },
    );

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
      },
    );
  }
}

enum _StepperMode { restock, consume }

class _Stepper extends StatefulWidget {
  const _Stepper({
    required this.mode,
    required this.available,
    required this.isSubmitting,
    required this.onSubmit,
  });

  final _StepperMode mode;
  final num available;
  final bool isSubmitting;
  final Future<bool> Function(num qty) onSubmit;

  @override
  State<_Stepper> createState() => _StepperState();
}

class _StepperState extends State<_Stepper> {
  final _qtyCtrl = TextEditingController(text: '1');
  String? _error;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    super.dispose();
  }

  num? _parseQty() {
    final n = num.tryParse(_qtyCtrl.text.trim());
    if (n == null || n <= 0 || !n.isFinite) return null;
    return n;
  }

  void _bump(num delta) {
    final cur = _parseQty() ?? 0;
    final next = widget.mode == _StepperMode.consume
        ? (cur + delta).clamp(1, widget.available)
        : (cur + delta).clamp(1, double.infinity);
    _qtyCtrl.text = next.toString();
    _qtyCtrl.selection = TextSelection.fromPosition(
      TextPosition(offset: _qtyCtrl.text.length),
    );
    if (_error != null) setState(() => _error = null);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final isConsume = widget.mode == _StepperMode.consume;
    final qty = _parseQty();
    if (qty == null) {
      setState(() => _error = l10n.pantrySuppliesConsumeQtyRequired);
      return;
    }
    if (isConsume && qty > widget.available) {
      setState(() => _error = l10n.pantrySuppliesConsumeQtyTooLarge);
      return;
    }
    setState(() => _error = null);
    final ok = await widget.onSubmit(qty);
    if (!mounted) return;
    if (ok) _qtyCtrl.text = '1';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isConsume = widget.mode == _StepperMode.consume;
    final disabled = widget.isSubmitting;
    final minBound = (_parseQty() ?? 1) <= 1;
    final maxBound =
        isConsume && (_parseQty() ?? widget.available) >= widget.available;
    final empty = isConsume && widget.available <= 0;

    return Row(
      children: [
        IconButton(
          tooltip: l10n.decreaseQuantityTooltip,
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: (disabled || empty || minBound) ? null : () => _bump(-1),
        ),
        Expanded(
          child: TextField(
            controller: _qtyCtrl,
            textAlign: TextAlign.center,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            enabled: !disabled && !empty,
            decoration: InputDecoration(
              labelText: isConsume
                  ? l10n.pantrySuppliesConsumeQtyLabel
                  : l10n.pantrySuppliesQuantityLabel,
              errorText: _error,
              isDense: true,
            ),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
        ),
        IconButton(
          tooltip: l10n.increaseQuantityTooltip,
          icon: const Icon(Icons.add_circle_outline),
          onPressed: (disabled || empty || maxBound) ? null : () => _bump(1),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        FilledButton.icon(
          icon: Icon(isConsume ? Icons.remove_done : Icons.add_box_outlined),
          label: Text(
            isConsume
                ? l10n.pantrySuppliesConsumeCta
                : l10n.pantrySuppliesRestockDialogTitle,
          ),
          style: FilledButton.styleFrom(
            backgroundColor: isConsume ? colors.danger : colors.success,
            foregroundColor: colors.accentInk,
          ),
          onPressed: (disabled || empty) ? null : _submit,
        ),
      ],
    );
  }
}
