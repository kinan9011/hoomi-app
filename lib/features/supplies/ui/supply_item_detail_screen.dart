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
import 'widgets/supplies_formatters.dart';

class SupplyItemDetailScreen extends ConsumerWidget {
  const SupplyItemDetailScreen({
    super.key,
    required this.itemId,
    this.showAppBar = true,
  });

  final String itemId;
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final provider = suppliesDetailControllerProvider(itemId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    // ref.listen for delete success navigation
    ref.listen(
      provider.select((state) => state.deleteStatus),
          (prev, next) {
        if (next == SuppliesMutationStatus.success) {
          controller.clearDeleteFeedback();
          if (context.mounted) {
            final messenger = ScaffoldMessenger.of(context);
            context.pop();
            messenger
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
      provider.select((state) => state.consumeStatus),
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
        appBar: showAppBar ? AppBar(leading: const BackButton()) : null,
        body: SafeArea(
          top: !showAppBar,
          child: LoadingView(
            message: l10n.pantrySuppliesDetailLoading,
            semanticsLabel: l10n.pantrySuppliesDetailLoading,
          ),
        ),
      );
    }

    if (state.status == SuppliesDetailStatus.notFound) {
      return Scaffold(
        appBar: showAppBar ? AppBar(leading: const BackButton()) : null,
        body: SafeArea(
          top: !showAppBar,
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
        appBar: showAppBar ? AppBar(leading: const BackButton()) : null,
        body: SafeArea(
          top: !showAppBar,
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
      appBar: showAppBar
          ? _buildAppBar(context, l10n, item, ref)
          : null,
      body: SafeArea(
        top: !showAppBar,
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          notificationPredicate: (n) => true,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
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

  PreferredSizeWidget _buildAppBar(
      BuildContext context,
      AppLocalizations l10n,
      SupplyItemOut item,
      WidgetRef ref,
      ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return AppBar(
      leading: const BackButton(),
      title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          tooltip: l10n.pantrySuppliesEditItemMenu,
          onPressed: () => _editItem(context, item),
        ),
        IconButton(
          icon: Icon(Icons.delete_outline, color: colors.danger),
          tooltip: l10n.pantrySuppliesDeleteItemMenu,
          onPressed: () => _showDeleteItemSheet(context, ref),
        ),
      ],
    );
  }

  Future<void> _editItem(BuildContext context, SupplyItemOut item) async {
    await context.push(
      Routes.pantrySuppliesEdit_(id: itemId),
      extra: item,
    );
    if (!context.mounted) return;
    await ProviderScope.containerOf(context, listen: false)
        .read(suppliesDetailControllerProvider(itemId).notifier)
        .refresh();
  }

  // ─── Sheet helpers ────────────────────────────────────────────────────────────

  void _showDeleteItemSheet(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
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
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _RestockSheetWrapper(
        itemId: item.id,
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
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _EditBatchSheetWrapper(
        itemId: item.id,
        batch: batch,
      ),
    );
  }

  void _showDeleteBatchSheet(BuildContext context, String batchId) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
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
    final horizontalPadding = context.isExpanded
        ? HoomiSpacing.xl
        : context.isMedium
        ? HoomiSpacing.lg
        : HoomiSpacing.md;
    final isRefreshing =
        state.status == SuppliesDetailStatus.loading && state.detail != null;

    return CustomScrollView(
      key: PageStorageKey<String>('supply-item-detail-${item.id}'),
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        if (isRefreshing)
          const SliverToBoxAdapter(
            child: LinearProgressIndicator(minHeight: 2),
          ),
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(
            horizontalPadding,
            HoomiSpacing.md,
            horizontalPadding,
            0,
          ),
          sliver: SliverList.list(
            children: [
              _OverviewLayout(item: item),
              const SizedBox(height: HoomiSpacing.md),
              _StockActionsCard(
                item: item,
                state: state,
                onConsume: onConsume,
                onRestock: onShowRestockSheet,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              _BatchesSectionHeader(
                count: item.batches.length,
                onAdd: () => onShowRestockSheet(1),
              ),
              const SizedBox(height: HoomiSpacing.sm),
            ],
          ),
        ),
        if (item.batches.isEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            sliver: SliverToBoxAdapter(
              child: _EmptyBatchesCard(onAdd: onShowRestockFromEmpty),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            sliver: _BatchGrid(
              batches: item.batches,
              unitName: AppLocalizations.of(context)!.foodUnitName(
                item.unit.name,
              ),
              onEdit: onShowEditBatchSheet,
              onDelete: onShowDeleteBatchSheet,
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl2)),
      ],
    );
  }
}

class _OverviewLayout extends StatelessWidget {
  const _OverviewLayout({required this.item});

  final SupplyItemOut item;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useColumns = constraints.maxWidth >= 760;
        final overview = _HeroCard(item: item);
        final stock = _StockStatusCard(item: item);

        if (!useColumns) {
          return Column(
            children: [
              overview,
              const SizedBox(height: HoomiSpacing.md),
              stock,
            ],
          );
        }

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: 3, child: overview),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(flex: 2, child: stock),
            ],
          ),
        );
      },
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
    final hasDetails = item.description.isNotEmpty || item.notes.isNotEmpty;

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ItemIconBubble(icon: item.icon, name: item.name),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onSurface,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.xs,
                      children: [
                        if (item.category != null)
                          _MetaChip(
                            label: item.category!.name,
                            icon: Icons.category_outlined,
                          ),
                        _MetaChip(
                          label: item.location?.name ??
                              l10n.pantrySuppliesDetailNoLocation,
                          icon: Icons.place_outlined,
                          muted: item.location == null,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (hasDetails) ...[
            const SizedBox(height: HoomiSpacing.lg),
            Divider(height: 1, color: colors.hairlineSoft),
          ],
          if (item.description.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            Text(
              item.description,
              style: textTheme.bodyLarge?.copyWith(
                color: colors.ink,
                height: 1.45,
              ),
            ),
          ],
          if (item.notes.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              item.notes,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.inkSoft,
                height: 1.4,
              ),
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
    final Widget content;
    if (hasEmoji) {
      content = Text(icon, style: textTheme.headlineMedium);
    } else if (name.isNotEmpty) {
      content = Text(
        name.characters.first.toUpperCase(),
        style: textTheme.titleLarge?.copyWith(
          color: colors.accentDeep,
          fontWeight: FontWeight.w700,
        ),
      );
    } else {
      content = Icon(Icons.inventory_2_outlined, color: colors.accentDeep);
    }

    return Semantics(
      image: hasEmoji,
      child: Container(
        width: 64,
        height: 64,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.accentSoft,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: content,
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
    final foreground = muted ? colors.inkMuted : colors.inkSoft;

    return Container(
      constraints: const BoxConstraints(maxWidth: 280),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        border: Border.all(color: colors.hairlineSoft),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: foreground),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: foreground,
              ),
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
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;
    final quantity = formatSupplyQuantity(context, item.quantity);
    final unitName = l10n.foodUnitName(item.unit.name);
    final expiry = item.expiryDate == null
        ? null
        : DateTime.tryParse(item.expiryDate!);
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isLowStock
                      ? colors.warning.withValues(alpha: 0.12)
                      : colors.accentSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(
                  isLowStock
                      ? Icons.inventory_2_outlined
                      : Icons.inventory_outlined,
                  color: isLowStock ? colors.warning : colors.accentDeep,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.pantrySuppliesTotalStock,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.lg),
          AnimatedSwitcher(
            duration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 220),
            child: FittedBox(
              key: ValueKey<num>(item.quantity),
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                l10n.pantrySuppliesQuantityWithUnit(quantity, unitName),
                style: textTheme.displaySmall?.copyWith(
                  color: isLowStock ? colors.warning : colors.ink,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                ),
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              if (isLowStock)
                _StatusChip(
                  icon: Icons.warning_amber_rounded,
                  label: l10n.pantrySuppliesLowStockChip,
                  color: colors.warning,
                ),
              if (expiry != null) _ExpiryChip(expiryDate: expiry),
              _StatusChip(
                icon: Icons.layers_outlined,
                label: l10n.pantrySuppliesDetailTotalBatches(
                  item.batches.length,
                ),
                color: colors.inkMuted,
              ),
            ],
          ),
          if (item.lowStockThreshold > 0) ...[
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.pantrySuppliesDetailStockThreshold(
                item.lowStockThreshold,
                unitName,
              ),
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          ],
          if (item.price != null) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              formatSupplyPrice(
                context,
                item.price,
                unavailable: l10n.foodAuditNotAvailable,
              ),
              style: textTheme.bodyLarge?.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          border: Border.all(color: color.withValues(alpha: 0.35)),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: HoomiSpacing.xs),
            Flexible(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpiryChip extends StatelessWidget {
  const _ExpiryChip({required this.expiryDate});

  final DateTime expiryDate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final today = DateUtils.dateOnly(DateTime.now());
    final expiry = DateUtils.dateOnly(expiryDate);
    final days = expiry.difference(today).inDays;
    final label = switch (days) {
      < 0 => l10n.foodBatchExpired,
      0 => l10n.foodBatchExpiresToday,
      1 => l10n.foodBatchExpiresTomorrow,
      <= 7 => l10n.foodBatchExpiresInDays(days),
      _ => l10n.foodBatchExpiresOn(formatSupplyDate(context, expiryDate)),
    };
    final color = days < 0
        ? colors.danger
        : days <= 7
        ? colors.warning
        : colors.success;

    return _StatusChip(
      icon: days < 0 ? Icons.event_busy_outlined : Icons.event_outlined,
      label: label,
      color: color,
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

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pantrySuppliesDetailStockActionsSection,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final useColumns = constraints.maxWidth >= 720;
              final add = _ActionSurface(
                child: _Stepper(
                  mode: _StepperMode.restock,
                  available: item.quantity,
                  isSubmitting:
                  state.restockStatus == SuppliesMutationStatus.submitting,
                  onSubmit: (quantity) {
                    onRestock(quantity);
                    return Future.value(true);
                  },
                ),
              );
              final consume = _ActionSurface(
                child: item.quantity > 0
                    ? _Stepper(
                  mode: _StepperMode.consume,
                  available: item.quantity,
                  isSubmitting: state.consumeStatus ==
                      SuppliesMutationStatus.submitting,
                  onSubmit: onConsume,
                )
                    : const _DisabledConsume(),
              );

              if (!useColumns) {
                return Column(
                  children: [
                    add,
                    const SizedBox(height: HoomiSpacing.md),
                    consume,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: add),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(child: consume),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ActionSurface extends StatelessWidget {
  const _ActionSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        border: Border.all(color: colors.hairlineSoft),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
      ),
      child: child,
    );
  }
}

class _DisabledConsume extends StatelessWidget {
  const _DisabledConsume();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: 20, color: colors.inkSoft),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              l10n.pantrySuppliesNoStockToConsume,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colors.inkSoft,
              ),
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
  late final TextEditingController _qtyCtrl;
  String? _error;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.mode == _StepperMode.consume &&
        widget.available > 0 &&
        widget.available < 1
        ? widget.available
        : 1;
    _qtyCtrl = TextEditingController(text: initial.toString());
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    super.dispose();
  }

  num? _parseQty() {
    final value = parseSupplyQuantity(context, _qtyCtrl.text);
    if (value == null || value <= 0 || !value.isFinite) return null;
    return value;
  }

  num get _minimum {
    if (widget.mode == _StepperMode.consume &&
        widget.available > 0 &&
        widget.available < 1) {
      return widget.available;
    }
    return 1;
  }

  void _bump(num delta) {
    final current = _parseQty() ?? _minimum;
    final upper = widget.mode == _StepperMode.consume
        ? widget.available
        : double.infinity;
    final next = (current + delta).clamp(_minimum, upper);
    _qtyCtrl.text = formatSupplyQuantity(context, next);
    _qtyCtrl.selection = TextSelection.collapsed(
      offset: _qtyCtrl.text.length,
    );
    if (_error != null) setState(() => _error = null);
  }

  Future<void> _submit() async {
    if (_isSubmitting || widget.isSubmitting) return;
    final l10n = AppLocalizations.of(context)!;
    final isConsume = widget.mode == _StepperMode.consume;
    final quantity = _parseQty();
    if (quantity == null) {
      setState(() => _error = l10n.pantrySuppliesConsumeQtyRequired);
      return;
    }
    if (isConsume && quantity > widget.available) {
      setState(() => _error = l10n.pantrySuppliesConsumeQtyTooLarge);
      return;
    }

    setState(() {
      _error = null;
      _isSubmitting = true;
    });
    final success = await widget.onSubmit(quantity);
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    if (success) {
      final resetValue = widget.mode == _StepperMode.consume &&
          widget.available > 0 &&
          widget.available < 1
          ? widget.available
          : 1;
      _qtyCtrl.text = formatSupplyQuantity(context, resetValue);
      _qtyCtrl.selection = TextSelection.collapsed(
        offset: _qtyCtrl.text.length,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final isConsume = widget.mode == _StepperMode.consume;
    final disabled = widget.isSubmitting || _isSubmitting;
    final quantity = _parseQty() ?? _minimum;
    final minBound = quantity <= _minimum;
    final maxBound = isConsume && quantity >= widget.available;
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

    final controls = Row(
      children: [
        IconButton.filledTonal(
          tooltip: l10n.decreaseQuantityTooltip,
          icon: const Icon(Icons.remove),
          onPressed: disabled || empty || minBound ? null : () => _bump(-1),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: TextField(
            controller: _qtyCtrl,
            textAlign: TextAlign.center,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.done,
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
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        IconButton.filledTonal(
          tooltip: l10n.increaseQuantityTooltip,
          icon: const Icon(Icons.add),
          onPressed: disabled || empty || maxBound ? null : () => _bump(1),
        ),
      ],
    );

    final action = FilledButton.icon(
      icon: disabled
          ? const SizedBox.square(
        dimension: 18,
        child: CircularProgressIndicator(strokeWidth: 2),
      )
          : Icon(ctaIcon),
      label: Text(ctaLabel),
      style: FilledButton.styleFrom(
        backgroundColor: ctaColor,
        foregroundColor: colors.accentInk,
        minimumSize: const Size(0, 48),
      ),
      onPressed: disabled || empty ? null : _submit,
    );

    return Semantics(
      label: fieldLabel,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final textScale = MediaQuery.textScalerOf(context).scale(1);
          final stack = constraints.maxWidth < 500 || textScale > 1.3;
          if (stack) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                controls,
                const SizedBox(height: HoomiSpacing.sm),
                action,
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: controls),
              const SizedBox(width: HoomiSpacing.sm),
              action,
            ],
          );
        },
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final title = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.pantrySuppliesDetailBatchesSection,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              l10n.pantrySuppliesDetailTotalBatches(count),
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          ],
        );
        final button = FilledButton.tonalIcon(
          onPressed: onAdd,
          icon: const Icon(Icons.add),
          label: Text(l10n.pantrySuppliesDetailAddBatch),
        );

        if (constraints.maxWidth < 420) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              title,
              const SizedBox(height: HoomiSpacing.md),
              button,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: title),
            const SizedBox(width: HoomiSpacing.md),
            button,
          ],
        );
      },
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
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 17;
    if (context.isCompact || largeText) {
      return SliverList.separated(
        itemCount: batches.length,
        separatorBuilder: (_, _) =>
        const SizedBox(height: HoomiSpacing.sm),
        itemBuilder: (_, index) => _buildCard(batches[index]),
      );
    }

    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 410,
        mainAxisExtent: 180,
        crossAxisSpacing: HoomiSpacing.sm,
        mainAxisSpacing: HoomiSpacing.sm,
      ),
      delegate: SliverChildBuilderDelegate(
            (context, index) => _buildCard(batches[index]),
        childCount: batches.length,
      ),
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
    final message = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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
      ],
    );
    final action = FilledButton.tonalIcon(
      onPressed: onAdd,
      icon: const Icon(Icons.add),
      label: Text(l10n.pantrySuppliesDetailAddBatch),
    );

    return HoomiCard(
      style: HoomiCardStyle.outlined,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final stack = constraints.maxWidth < 480 ||
                MediaQuery.textScalerOf(context).scale(1) > 1.3;
            if (stack) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  message,
                  const SizedBox(height: HoomiSpacing.md),
                  action,
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: message),
                const SizedBox(width: HoomiSpacing.md),
                action,
              ],
            );
          },
        ),
      ),
    );
  }
}

// ─── Restock Sheet Wrapper ───────────────────────────────────────────────────

class _RestockSheetWrapper extends ConsumerWidget {
  const _RestockSheetWrapper({
    required this.itemId,
    this.initialQuantity,
  });

  final String itemId;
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
            final messenger = ScaffoldMessenger.of(context);
            Navigator.of(context).pop();
            messenger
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
    required this.batch,
  });

  final String itemId;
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
            final messenger = ScaffoldMessenger.of(context);
            Navigator.of(context).pop();
            messenger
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