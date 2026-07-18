import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/widgets/pantry_batch_card.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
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
    final controller = ref.read(
      suppliesDetailControllerProvider(itemId).notifier,
    );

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
        body: SafeArea(
          child: LoadingView(
            message: l10n.pantrySuppliesDetailLoading,
            semanticsLabel: l10n.pantrySuppliesDetailLoading,
          ),
        ),
      );
    }

    if (state.status == SuppliesDetailStatus.notFound) {
      return Scaffold(
        body: SafeArea(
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
        body: SafeArea(
          child: ErrorView(
            message: l10n.pantrySuppliesDetailError,
            retryLabel: l10n.commonRetry,
            onRetry: controller.retry,
          ),
        ),
      );
    }

    final item = state.detail!;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.pantrySuppliesEditItemMenu,
            onPressed: () => context.push(
              Routes.pantrySuppliesEdit_(id: itemId),
              extra: item,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            tooltip: l10n.pantrySuppliesDeleteItemMenu,
            onPressed: () => _showDeleteItemSheet(context, ref),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          notificationPredicate: (n) => true,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: _Body(
                item: item,
                state: state,
                onConsume: (qty) =>
                    controller.consumeItem(SupplyConsumeRequest(quantity: qty)),
                onShowRestockSheet: (initialQty) => _showRestockSheet(
                  context,
                  item,
                  initialQuantity: initialQty,
                ),
                onShowEditBatchSheet: (batch) =>
                    _showEditBatchSheet(context, item, batch),
                onShowDeleteBatchSheet: (batchId) =>
                    _showDeleteBatchSheet(context, batchId),
                onShowRestockFromEmpty: () => _showRestockSheet(context, item),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─── Sheet helpers ────────────────────────────────────────────────────────────

  void _showDeleteItemSheet(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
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

  void _showDeleteBatchSheet(BuildContext context, String batchId) {
    final l10n = AppLocalizations.of(context)!;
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
          ProviderScope.containerOf(context, listen: false)
              .read(suppliesDetailControllerProvider(itemId).notifier)
              .deleteBatch(batchId);
        },
      ),
    );
  }
}

// ─── Body ────────────────────────────────────────────────────────────────────

class _Body extends StatelessWidget {
  const _Body({
    required this.item,
    required this.state,
    required this.onConsume,
    required this.onShowRestockSheet,
    required this.onShowEditBatchSheet,
    required this.onShowDeleteBatchSheet,
    required this.onShowRestockFromEmpty,
  });

  final SupplyItemOut item;
  final SuppliesDetailState state;
  final Future<bool> Function(num qty) onConsume;
  final void Function(num initialQty) onShowRestockSheet;
  final void Function(SupplyItemBatchOut batch) onShowEditBatchSheet;
  final void Function(String batchId) onShowDeleteBatchSheet;
  final VoidCallback onShowRestockFromEmpty;

  @override
  Widget build(BuildContext context) {
    final isExpanded = context.isExpanded;
    final hPad = isExpanded ? HoomiSpacing.xl : HoomiSpacing.md;

    final hero = _HeroCard(item: item);
    final status = _StockStatusCard(item: item);

    final topSection = isExpanded
        ? IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: hero),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(child: status),
              ],
            ),
          )
        : Column(children: [hero, status]);

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(hPad, HoomiSpacing.md, hPad, 0),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              topSection,
              const SizedBox(height: HoomiSpacing.md),
              _StockActionsCard(
                item: item,
                state: state,
                onConsume: onConsume,
                onRestock: onShowRestockSheet,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              _BatchesSectionHeader(
                count: item.batches.length,
                onAdd: () => onShowRestockSheet(1),
              ),
              const SizedBox(height: HoomiSpacing.sm),
            ]),
          ),
        ),
        if (item.batches.isEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            sliver: SliverToBoxAdapter(
              child: _EmptyBatchesCard(onAdd: onShowRestockFromEmpty),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            sliver: _BatchGrid(
              batches: item.batches,
              unitName: item.unit.name,
              onEdit: onShowEditBatchSheet,
              onDelete: onShowDeleteBatchSheet,
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl2)),
      ],
    );
  }
}

// ─── Hero card ───────────────────────────────────────────────────────────────

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.item});

  final SupplyItemOut item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _ItemIconBubble(icon: item.icon, name: item.name),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (item.category != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
                        child: _MetaChip(
                          label: item.category!.name,
                          icon: Icons.category_outlined,
                        ),
                      ),
                    if (item.location != null)
                      _MetaChip(
                        label: item.location!.name,
                        icon: Icons.place_outlined,
                      )
                    else
                      _MetaChip(
                        label: l10n.pantrySuppliesDetailNoLocation,
                        icon: Icons.place_outlined,
                        muted: true,
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (item.description.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            Text(
              item.description,
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
          ],
          if (item.notes.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              item.notes,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}

class _ItemIconBubble extends StatelessWidget {
  const _ItemIconBubble({required this.icon, required this.name});

  final String icon;
  final String name;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final hasEmoji = icon.isNotEmpty;
    return Semantics(
      image: hasEmoji,
      child: Container(
        width: 56,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.accentSoft,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: hasEmoji
            ? Text(icon, style: textTheme.headlineSmall)
            : Text(
                name.isNotEmpty ? name.characters.first.toUpperCase() : '?',
                style: textTheme.titleLarge?.copyWith(
                  color: colors.accentDeep,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.label,
    required this.icon,
    this.muted = false,
  });

  final String label;
  final IconData icon;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final fg = muted ? colors.inkMuted : colors.inkSoft;
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              style: textTheme.labelMedium?.copyWith(color: fg),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stock status card ───────────────────────────────────────────────────────

class _StockStatusCard extends StatelessWidget {
  const _StockStatusCard({required this.item});

  final SupplyItemOut item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final isLowStock =
        item.lowStockThreshold > 0 && item.quantity < item.lowStockThreshold;

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.pantrySuppliesTotalStock,
            style: textTheme.labelMedium?.copyWith(
              color: colors.inkMuted,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            '${item.quantity} ${item.unit.name}',
            style: textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: isLowStock ? colors.warning : colors.ink,
            ),
          ),
          if (isLowStock) ...[
            const SizedBox(height: HoomiSpacing.sm),
            _LowStockChip(label: l10n.pantrySuppliesLowStockChip),
          ],
          const SizedBox(height: HoomiSpacing.md),
          if (item.lowStockThreshold > 0)
            Text(
              l10n.pantrySuppliesDetailStockThreshold(
                item.lowStockThreshold,
                item.unit.name,
              ),
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            )
          else
            Text(
              l10n.pantrySuppliesQuantityLabel,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
        ],
      ),
    );
  }
}

class _LowStockChip extends StatelessWidget {
  const _LowStockChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: colors.warning.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          border: Border.all(color: colors.warning.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_amber_rounded, size: 16, color: colors.warning),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              label,
              style: textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.warning,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Stock actions card ──────────────────────────────────────────────────────

class _StockActionsCard extends StatelessWidget {
  const _StockActionsCard({
    required this.item,
    required this.state,
    required this.onConsume,
    required this.onRestock,
  });

  final SupplyItemOut item;
  final SuppliesDetailState state;
  final Future<bool> Function(num qty) onConsume;
  final void Function(num qty) onRestock;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isExpanded = context.isExpanded;

    final restockStepper = _Stepper(
      mode: _StepperMode.restock,
      available: item.quantity,
      isSubmitting: state.restockStatus == SuppliesMutationStatus.submitting,
      onSubmit: (qty) {
        onRestock(qty);
        return Future.value(true);
      },
    );

    final widgets = <Widget>[
      _Stepper(
        mode: _StepperMode.consume,
        available: item.quantity,
        isSubmitting: state.consumeStatus == SuppliesMutationStatus.submitting,
        onSubmit: onConsume,
      ),
    ];

    final body = isExpanded
        ? IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: restockStepper),
                Container(
                  width: 1,
                  margin: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
                  color: colors.hairlineSoft,
                ),
                Expanded(
                  child: item.quantity > 0
                      ? widgets.first
                      : _DisabledConsume(l10n: l10n),
                ),
              ],
            ),
          )
        : Column(
            children: [
              restockStepper,
              if (item.quantity > 0) ...[
                const SizedBox(height: HoomiSpacing.md),
                widgets.first,
              ] else
                _DisabledConsume(l10n: l10n),
            ],
          );

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pantrySuppliesDetailStockActionsSection,
            style: textTheme.labelMedium?.copyWith(
              color: colors.inkMuted,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          body,
        ],
      ),
    );
  }
}

class _DisabledConsume extends StatelessWidget {
  const _DisabledConsume({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: 18, color: colors.inkMuted),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              l10n.pantrySuppliesConsumeQtyTooLarge,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stepper ─────────────────────────────────────────────────────────────────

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
    if (ok) {
      _qtyCtrl.text = '1';
      _qtyCtrl.selection = TextSelection.fromPosition(
        const TextPosition(offset: 1),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final isConsume = widget.mode == _StepperMode.consume;
    final disabled = widget.isSubmitting;
    final minBound = (_parseQty() ?? 1) <= 1;
    final maxBound =
        isConsume && (_parseQty() ?? widget.available) >= widget.available;
    final empty = isConsume && widget.available <= 0;
    final ctaIcon = isConsume
        ? Icons.remove_done_outlined
        : Icons.add_box_outlined;
    final ctaLabel = isConsume
        ? l10n.pantrySuppliesConsumeCta
        : l10n.pantrySuppliesRestockDialogTitle;
    final ctaColor = isConsume ? colors.danger : colors.success;
    final fieldLabel = isConsume
        ? l10n.pantrySuppliesConsumeQtyLabel
        : l10n.pantrySuppliesQuantityLabel;

    return Semantics(
      label: fieldLabel,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton.filledTonal(
            tooltip: l10n.decreaseQuantityTooltip,
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: (disabled || empty || minBound) ? null : () => _bump(-1),
          ),
          Expanded(
            child: TextField(
              controller: _qtyCtrl,
              textAlign: TextAlign.center,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              enabled: !disabled && !empty,
              decoration: InputDecoration(
                labelText: fieldLabel,
                errorText: _error,
                isDense: true,
              ),
              style: textTheme.titleMedium,
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
          ),
          IconButton.filledTonal(
            tooltip: l10n.increaseQuantityTooltip,
            icon: const Icon(Icons.add_circle_outline),
            onPressed: (disabled || empty || maxBound) ? null : () => _bump(1),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          FilledButton.icon(
            icon: Icon(ctaIcon),
            label: Text(ctaLabel),
            style: FilledButton.styleFrom(
              backgroundColor: ctaColor,
              foregroundColor: colors.accentInk,
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
            ),
            onPressed: (disabled || empty) ? null : _submit,
          ),
        ],
      ),
    );
  }
}

// ─── Batches section ─────────────────────────────────────────────────────────

class _BatchesSectionHeader extends StatelessWidget {
  const _BatchesSectionHeader({required this.count, required this.onAdd});

  final int count;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.pantrySuppliesDetailBatchesSection.toUpperCase(),
                style: textTheme.labelMedium?.copyWith(
                  color: colors.inkMuted,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.pantrySuppliesDetailTotalBatches(count),
                style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BatchGrid extends StatelessWidget {
  const _BatchGrid({
    required this.batches,
    required this.unitName,
    required this.onEdit,
    required this.onDelete,
  });

  final List<SupplyItemBatchOut> batches;
  final String unitName;
  final void Function(SupplyItemBatchOut batch) onEdit;
  final void Function(String batchId) onDelete;

  @override
  Widget build(BuildContext context) {
    final isExpanded = context.isExpanded;
    final isMedium = context.isMedium;

    if (isExpanded) {
      return SliverGrid(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 320,
          mainAxisExtent: 132,
          crossAxisSpacing: HoomiSpacing.sm,
          mainAxisSpacing: HoomiSpacing.sm,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, i) => _buildCard(batches[i]),
          childCount: batches.length,
        ),
      );
    }
    if (isMedium) {
      return SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 132,
          crossAxisSpacing: HoomiSpacing.sm,
          mainAxisSpacing: HoomiSpacing.sm,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, i) => _buildCard(batches[i]),
          childCount: batches.length,
        ),
      );
    }
    return SliverList.separated(
      itemCount: batches.length,
      separatorBuilder: (_, i) => const SizedBox(height: HoomiSpacing.sm),
      itemBuilder: (_, i) => _buildCard(batches[i]),
    );
  }

  Widget _buildCard(SupplyItemBatchOut batch) {
    return PantryBatchCard(
      batch: batch,
      unitName: unitName,
      onEdit: () => onEdit(batch),
      onDelete: () => onDelete(batch.id),
    );
  }
}

class _EmptyBatchesCard extends StatelessWidget {
  const _EmptyBatchesCard({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return HoomiCard(
      style: HoomiCardStyle.outlined,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.lg,
        ),
        child: Row(
          children: [
            Icon(Icons.inventory_2_outlined, color: colors.inkMuted),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Text(
                l10n.pantrySuppliesDetailNoBatches,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            FilledButton.tonalIcon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: Text(l10n.pantrySuppliesDetailAddBatch),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Popup menu row ──────────────────────────────────────────────────────────

class _PopupMenuRow extends StatelessWidget {
  const _PopupMenuRow({required this.icon, required this.label, this.tone});

  final IconData icon;
  final String label;
  final Color? tone;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final fg = tone ?? colors.ink;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          Icon(icon, size: 20, color: fg),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Restock Sheet Wrapper ───────────────────────────────────────────────────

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
    final controller = ref.read(
      suppliesDetailControllerProvider(itemId).notifier,
    );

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
    final controller = ref.read(
      suppliesDetailControllerProvider(itemId).notifier,
    );

    ref.listen(
      suppliesDetailControllerProvider(itemId).select((s) => s.batchStatus),
      (prev, next) {
        if (next == SuppliesMutationStatus.success) {
          controller.clearBatchFeedback();
          if (context.mounted) {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(SnackBar(content: Text(l10n.pantryBatchUpdated)));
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
