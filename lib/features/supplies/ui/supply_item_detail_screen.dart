import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_quantity_format.dart';
import '../../../core/pantry/widgets/pantry_batch_card.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import '../data/supplies_detail_controller.dart';
import '../models/supplies_models.dart';
import 'widgets/supplies_formatters.dart';
import '../../../core/widgets/one_ui.dart';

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
    final provider = suppliesDetailControllerProvider(itemId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    // ref.listen for delete success navigation
    ref.listen(provider.select((state) => state.deleteStatus), (prev, next) {
      if (next == SuppliesMutationStatus.success) {
        controller.clearDeleteFeedback();
        if (context.mounted) {
          final messenger = ScaffoldMessenger.of(context);
          context.pop();
          messenger
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  controller.lastWriteQueued
                      ? l10n.savedOfflineWillSync
                      : l10n.pantrySuppliesDeleteSuccess,
                ),
              ),
            );
        }
      }
    });

    ref.listen(provider.select((state) => state.deleteStatus), (prev, next) {
      if (next == SuppliesMutationStatus.failure && context.mounted) {
        controller.clearDeleteFeedback();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.pantrySuppliesDeleteError)),
          );
      }
    });

    // ref.listen for consume feedback
    ref.listen(provider.select((state) => state.consumeStatus), (prev, next) {
      if (next == SuppliesMutationStatus.success) {
        if (context.mounted) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  controller.lastWriteQueued
                      ? l10n.savedOfflineWillSync
                      : l10n.pantrySuppliesConsumeSuccess,
                ),
              ),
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
    });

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
    final canAddToShoppingList = ref
        .watch(usableModulesProvider)
        .contains(HoomiModule.shopping.id);

    return Scaffold(
      appBar: showAppBar ? _buildAppBar(context, l10n, item, ref) : null,
      body: SafeArea(
        top: !showAppBar,
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          notificationPredicate: (notification) => true,
          child: _Body(
            item: item,
            state: state,
            canAddToShoppingList: canAddToShoppingList,
            onAddBatch: () =>
                _showBatchSheet(context, PantryBatchFormMode.addBatch),
            onShowEditBatchSheet: (batch) => _showBatchSheet(
              context,
              PantryBatchFormMode.editBatch,
              batch: batch,
            ),
            onShowDeleteBatchSheet: (batchId) =>
                _showDeleteBatchSheet(context, batchId),
            onAddToShoppingList: () =>
                _showAddToShoppingListSheet(context, item),
          ),
        ),
      ),
      bottomNavigationBar: _DetailActionBar(
        item: item,
        state: state,
        onRestock: () => _showBatchSheet(context, PantryBatchFormMode.restock),
        onConsume: () => _showConsumeSheet(context, item, controller),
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
    await context.push(Routes.pantrySuppliesEdit_(id: itemId), extra: item);
    if (!context.mounted) return;
    await ProviderScope.containerOf(
      context,
      listen: false,
    ).read(suppliesDetailControllerProvider(itemId).notifier).refresh();
  }

  // ─── Sheet helpers ────────────────────────────────────────────────────────────

  Future<void> _showAddToShoppingListSheet(
    BuildContext context,
    SupplyItemOut item,
  ) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => AddToShoppingListSheet(
        name: item.name,
        unit: item.unit.toJson(),
        suppliesItemId: item.id,
      ),
    );
  }

  void _showDeleteItemSheet(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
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

  void _showBatchSheet(
    BuildContext context,
    PantryBatchFormMode mode, {
    SupplyItemBatchOut? batch,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => _BatchSheet(itemId: itemId, mode: mode, batch: batch),
    );
  }

  void _showConsumeSheet(
    BuildContext context,
    SupplyItemOut item,
    SuppliesDetailController controller,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      useRootNavigator: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (sheetContext) => _ConsumeStockSheet(
        available: item.quantity,
        isSubmitting:
            ProviderScope.containerOf(
              context,
              listen: false,
            ).read(suppliesDetailControllerProvider(itemId)).consumeStatus ==
            SuppliesMutationStatus.submitting,
        onSubmit: (quantity) async {
          final success = await controller.consumeItem(
            SupplyConsumeRequest(quantity: quantity),
          );
          if (success && sheetContext.mounted) {
            Navigator.of(sheetContext).pop();
          }
          return success;
        },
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
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.pantryBatchDeleteTitle,
        description: l10n.pantryBatchDeleteDescription,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.pantrySuppliesDetailGoBack,
        onConfirm: () async {
          final container = ProviderScope.containerOf(context, listen: false);
          final provider = suppliesDetailControllerProvider(itemId);
          final messenger = ScaffoldMessenger.of(context);
          await container.read(provider.notifier).deleteBatch(batchId);
          final ok =
              container.read(provider).batchStatus ==
              SuppliesMutationStatus.success;
          messenger
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  ok
                      ? l10n.pantryBatchDeleteSuccess
                      : l10n.pantrySuppliesBatchDeleteError,
                ),
              ),
            );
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
    required this.canAddToShoppingList,
    required this.onAddBatch,
    required this.onShowEditBatchSheet,
    required this.onShowDeleteBatchSheet,
    required this.onAddToShoppingList,
  });

  final SupplyItemOut item;
  final SuppliesDetailState state;
  final bool canAddToShoppingList;
  final VoidCallback onAddBatch;
  final void Function(SupplyItemBatchOut batch) onShowEditBatchSheet;
  final void Function(String batchId) onShowDeleteBatchSheet;
  final VoidCallback onAddToShoppingList;

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = HoomiOneUi.horizontalInset(
      context,
      maxWidth: HoomiOneUi.detailMaxContentWidth,
    );
    final isRefreshing = state.isRefreshing;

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
              _OverviewLayout(
                item: item,
                canAddToShoppingList: canAddToShoppingList,
                onAddToShoppingList: onAddToShoppingList,
              ),
              const SizedBox(height: HoomiOneUi.largeSectionSpacing),
              _BatchesSectionHeader(
                count: item.batches.length,
                onAdd: onAddBatch,
              ),
              const SizedBox(height: HoomiSpacing.sm),
            ],
          ),
        ),
        if (item.batches.isEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            sliver: SliverToBoxAdapter(
              child: _EmptyBatchesCard(onAdd: onAddBatch),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            sliver: _BatchGrid(
              batches: item.batches,
              unitName: pantryUnitLabel(
                AppLocalizations.of(context)!,
                item.unit,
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
  const _OverviewLayout({
    required this.item,
    required this.canAddToShoppingList,
    required this.onAddToShoppingList,
  });

  final SupplyItemOut item;
  final bool canAddToShoppingList;
  final VoidCallback onAddToShoppingList;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useColumns = constraints.maxWidth >= 760;
        final overview = _HeroCard(item: item);
        final stock = _StockStatusCard(
          item: item,
          canAddToShoppingList: canAddToShoppingList,
          onAddToShoppingList: onAddToShoppingList,
        );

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
    final hasDetails = item.description.isNotEmpty || item.notes.isNotEmpty;

    return HoomiOneUiFocusBlock(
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
                      style: HoomiOneUi.title(context)?.copyWith(
                        fontWeight: FontWeight.w500,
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
                          HoomiMetaChip(
                            label: item.category!.name,
                            icon: Icons.category_outlined,
                          ),
                        HoomiMetaChip(
                          label:
                              item.location?.name ??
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
              style: HoomiOneUi.body(
                context,
              )?.copyWith(color: colors.ink, height: 1.45),
            ),
          ],
          if (item.notes.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              item.notes,
              style: HoomiOneUi.body(
                context,
              )?.copyWith(color: colors.inkSoft, height: 1.4),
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
          borderRadius: BorderRadius.circular(
            HoomiOneUi.compactThumbnailRadius,
          ),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: content,
      ),
    );
  }
}

// ─── Stock status card ───────────────────────────────────────────────────────

class _StockStatusCard extends StatelessWidget {
  const _StockStatusCard({
    required this.item,
    required this.canAddToShoppingList,
    required this.onAddToShoppingList,
  });

  final SupplyItemOut item;
  final bool canAddToShoppingList;
  final VoidCallback onAddToShoppingList;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final isLowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;
    final unitName = pantryUnitLabel(l10n, item.unit);
    final expiry = item.expiryDate == null
        ? null
        : DateTime.tryParse(item.expiryDate!);
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return HoomiOneUiInteractionBlock(
      padding: const EdgeInsets.all(HoomiOneUi.sectionSpacing),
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
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 220),
            child: FittedBox(
              key: ValueKey<num>(item.quantity),
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                formatPantryQuantityWithUnit(context, item.quantity, unitName),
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
              style: HoomiOneUi.body(
                context,
              )?.copyWith(color: colors.ink, fontWeight: FontWeight.w700),
            ),
          ],
          if (canAddToShoppingList && isLowStock) ...[
            const SizedBox(height: HoomiSpacing.md),
            OutlinedButton.icon(
              onPressed: onAddToShoppingList,
              icon: const Icon(Icons.add_shopping_cart_outlined),
              label: Text(l10n.pantryAddToShoppingListAction),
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

class _DetailActionBar extends StatelessWidget {
  const _DetailActionBar({
    required this.item,
    required this.state,
    required this.onRestock,
    required this.onConsume,
  });

  final SupplyItemOut item;
  final SuppliesDetailState state;
  final VoidCallback onRestock;
  final VoidCallback onConsume;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final restocking = state.restockStatus == SuppliesMutationStatus.submitting;
    final consuming = state.consumeStatus == SuppliesMutationStatus.submitting;

    return HoomiOneUiBottomActionBar(
      maxWidth: HoomiOneUi.detailMaxContentWidth,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stack =
              constraints.maxWidth < 420 || HoomiOneUi.isLargeText(context);
          final restock = FilledButton.icon(
            onPressed: restocking ? null : onRestock,
            icon: restocking
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add_box_outlined),
            label: Text(l10n.suppliesRestockAction),
          );
          final consume = FilledButton.tonalIcon(
            onPressed: consuming || item.quantity <= 0 ? null : onConsume,
            icon: consuming
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.remove_done_outlined),
            label: Text(l10n.pantrySuppliesConsumeCta),
          );

          if (stack) {
            // min: a max-height Column in bottomNavigationBar took the whole
            // screen on phones and collapsed the body to zero height.
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [restock, const SizedBox(height: 8), consume],
            );
          }

          return Row(
            children: [
              Expanded(child: restock),
              const SizedBox(width: HoomiOneUi.sectionSpacing),
              Expanded(child: consume),
            ],
          );
        },
      ),
    );
  }
}

class _ConsumeStockSheet extends StatelessWidget {
  const _ConsumeStockSheet({
    required this.available,
    required this.isSubmitting,
    required this.onSubmit,
  });

  final num available;
  final bool isSubmitting;
  final Future<bool> Function(num quantity) onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    return AnimatedPadding(
      duration: HoomiOneUi.motionDuration(
        context,
        const Duration(milliseconds: 180),
      ),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiOneUi.minimumSideMargin,
          8,
          HoomiOneUi.minimumSideMargin,
          HoomiOneUi.sectionSpacing,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.pantrySuppliesConsumeCta,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Roboto',
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: HoomiOneUi.sectionSpacing),
            _Stepper(
              available: available,
              isSubmitting: isSubmitting,
              onSubmit: onSubmit,
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Stepper ─────────────────────────────────────────────────────────────────

class _Stepper extends StatefulWidget {
  const _Stepper({
    required this.available,
    required this.isSubmitting,
    required this.onSubmit,
  });

  final num available;
  final bool isSubmitting;
  final Future<bool> Function(num quantity) onSubmit;

  @override
  State<_Stepper> createState() => _StepperState();
}

class _StepperState extends State<_Stepper> {
  late final TextEditingController _quantityController;
  String? _error;
  bool _submitting = false;

  // Supplies quantities are whole numbers (Go `int` on the backend).
  static const num _minimum = 1;

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController(text: '1');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final value = _parseQuantity() ?? _minimum;
    _setQuantity(value);
  }

  @override
  void didUpdateWidget(covariant _Stepper oldWidget) {
    super.didUpdateWidget(oldWidget);
    final value = _parseQuantity();
    if (widget.available > 0 && (value == null || value > widget.available)) {
      _setQuantity(_minimum);
    }
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  num? _parseQuantity() {
    final value = parseSupplyQuantity(context, _quantityController.text);
    if (value == null || value <= 0 || !value.isFinite) return null;
    return value;
  }

  bool get _isWhole {
    final value = _parseQuantity();
    return value != null && value == value.truncate();
  }

  void _setQuantity(num quantity) {
    _quantityController.text = formatSupplyQuantity(context, quantity);
    _quantityController.selection = TextSelection.collapsed(
      offset: _quantityController.text.length,
    );
  }

  void _bump(num delta) {
    final current = _parseQuantity() ?? _minimum;
    final next = (current.truncate() + delta).clamp(_minimum, widget.available);
    _setQuantity(next);
    if (_error != null) setState(() => _error = null);
  }

  Future<void> _submit() async {
    if (_submitting || widget.isSubmitting) return;
    final l10n = AppLocalizations.of(context)!;
    final quantity = _parseQuantity();
    if (quantity == null) {
      setState(() => _error = l10n.pantrySuppliesConsumeQtyRequired);
      return;
    }
    if (!_isWhole) {
      setState(() => _error = l10n.foodQuantityWholeNumber);
      return;
    }
    if (quantity > widget.available) {
      setState(() => _error = l10n.pantrySuppliesConsumeQtyTooLarge);
      return;
    }

    setState(() {
      _error = null;
      _submitting = true;
    });
    final success = await widget.onSubmit(quantity);
    if (!mounted) return;
    setState(() => _submitting = false);
    if (success) _setQuantity(_minimum);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final disabled = widget.isSubmitting || _submitting;
    final current = _parseQuantity() ?? _minimum;
    final minimumReached = current <= _minimum;
    final maximumReached = current >= widget.available;
    final noStock = widget.available <= 0;

    final controls = Row(
      children: [
        IconButton.filledTonal(
          tooltip: l10n.decreaseQuantityTooltip,
          onPressed: disabled || noStock || minimumReached
              ? null
              : () => _bump(-1),
          icon: const Icon(Icons.remove),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            controller: _quantityController,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            enabled: !disabled && !noStock,
            decoration: InputDecoration(
              labelText: l10n.pantrySuppliesConsumeQtyLabel,
              errorText: _error,
              isDense: true,
            ),
            style: HoomiOneUi.title(context),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(
          tooltip: l10n.increaseQuantityTooltip,
          onPressed: disabled || noStock || maximumReached
              ? null
              : () => _bump(1),
          icon: const Icon(Icons.add),
        ),
      ],
    );

    final action = FilledButton.icon(
      onPressed: disabled || noStock ? null : _submit,
      style: FilledButton.styleFrom(
        backgroundColor: colorScheme.error,
        foregroundColor: colorScheme.onError,
        minimumSize: const Size(0, HoomiOneUi.minimumTouchTarget),
      ),
      icon: disabled
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.remove_done_outlined),
      label: Text(l10n.pantrySuppliesConsumeCta),
    );

    return Semantics(
      container: true,
      label: l10n.pantrySuppliesConsumeQtyLabel,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stack =
              constraints.maxWidth < 430 || HoomiOneUi.isLargeText(context);
          if (stack) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [controls, const SizedBox(height: 8), action],
            );
          }
          return Row(
            children: [
              Expanded(child: controls),
              const SizedBox(width: 8),
              Flexible(child: action),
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
        separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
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

    return HoomiOneUiInteractionBlock(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stack =
              constraints.maxWidth < 480 ||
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
    );
  }
}

// ─── Batch / restock sheet ───────────────────────────────────────────────────

/// Add batch, edit batch and restock share one sheet. A failed write keeps
/// the sheet open with the user's input and an inline error; success closes
/// it and confirms with a snackbar.
class _BatchSheet extends ConsumerWidget {
  const _BatchSheet({required this.itemId, required this.mode, this.batch});

  final String itemId;
  final PantryBatchFormMode mode;
  final SupplyItemBatchOut? batch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = suppliesDetailControllerProvider(itemId);
    final controller = ref.read(provider.notifier);

    Future<void> run(
      Future<void> Function() write,
      SuppliesMutationStatus Function(SuppliesDetailState state) status,
      String successMessage, {
      bool restock = false,
    }) async {
      await write();
      final state = ref.read(provider);
      if (status(state) != SuppliesMutationStatus.success) {
        // PantryBatchFormSheet turns this into its inline error (409 =
        // duplicate batch number).
        throw (restock ? state.restockError : state.batchError) ??
            StateError('supplies batch write failed');
      }
      if (!context.mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pop();
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              restock && controller.lastWriteQueued
                  ? l10n.savedOfflineWillSync
                  : successMessage,
            ),
          ),
        );
    }

    return PantryBatchFormSheet(
      mode: mode,
      initialBatch: batch,
      // Supplies quantities are integers on the backend.
      wholeQuantity: true,
      onRestockSubmit: (request) => run(
        () => controller.restockItem(request),
        (s) => s.restockStatus,
        l10n.pantrySuppliesRestockSuccess,
        restock: true,
      ),
      onBatchSubmit: (_, supplies) {
        final req = supplies!;
        final existing = batch;
        if (existing == null) {
          return run(
            () => controller.addBatch(req),
            (s) => s.batchStatus,
            l10n.pantrySuppliesBatchAdded,
          );
        }
        return run(
          () => controller.updateBatch(
            existing.id,
            SupplyItemBatchUpdate(
              quantity: req.quantity,
              price: req.price,
              expiryDate: req.expiryDate,
              notes: req.notes,
              purchaseDate: req.purchaseDate,
              batchNumber: req.batchNumber,
              lotNumber: req.lotNumber,
              manufacturer: req.manufacturer,
            ),
          ),
          (s) => s.batchStatus,
          l10n.pantryBatchUpdated,
        );
      },
    );
  }
}
