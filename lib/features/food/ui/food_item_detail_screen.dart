import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/pantry/pantry_quantity_format.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/utils/calendar_days.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import '../data/food_detail_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_batch_row.dart';
import 'widgets/food_number_input.dart';
import 'widgets/food_price_history_section.dart';
import 'widgets/food_product_facts_card.dart';
import 'widgets/food_warning_banner.dart';

class FoodItemDetailScreen extends ConsumerWidget {
  const FoodItemDetailScreen({
    super.key,
    required this.itemId,
    required this.showAppBar,
  });

  final String itemId;
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = foodDetailControllerProvider(itemId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    ref.listen(provider.select((value) => value.deleteStatus), (
      previous,
      next,
    ) {
      if (next == FoodMutationStatus.success) {
        controller.clearDeleteFeedback();
        if (!context.mounted) return;
        final messenger = ScaffoldMessenger.of(context);
        context.pop();
        messenger
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.foodDeleteSuccess)));
      } else if (next == FoodMutationStatus.failure) {
        controller.clearDeleteFeedback();
        if (!context.mounted) return;
        _showSnackBar(context, l10n.foodDetailDeleteError);
      }
    });

    ref.listen(provider.select((value) => value.consumeStatus), (
      previous,
      next,
    ) {
      if (next == FoodMutationStatus.success) {
        controller.clearConsumeFeedback();
        if (!context.mounted) return;
        _showSnackBar(context, l10n.foodConsumeSuccess);
      } else if (next == FoodMutationStatus.failure) {
        // 422 = more than the stock left (e.g. consumed on another device).
        final overConsumed =
            ref.read(provider).consumeError is ValidationException;
        controller.clearConsumeFeedback();
        if (!context.mounted) return;
        _showSnackBar(
          context,
          overConsumed
              ? l10n.foodDetailQuantityTooLarge
              : l10n.foodConsumeError,
        );
      }
    });

    final item = state.detail;
    if (item == null &&
        state.status != FoodDetailStatus.notFound &&
        state.status != FoodDetailStatus.failure) {
      // Also covers the frames after a successful delete, which clears the
      // detail before the pop finishes (used to crash on `detail!`).
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          // top: false,
          child: LoadingView(
            message: l10n.foodDetailLoading,
            semanticsLabel: l10n.foodDetailLoading,
          ),
        ),
      );
    }

    if (state.status == FoodDetailStatus.notFound) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          // top: false,
          child: EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.foodDetailNotFound,
            subtitle: l10n.foodDetailNotFoundBody,
            action: FilledButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(l10n.foodDetailGoBack),
            ),
          ),
        ),
      );
    }

    if (item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          // top: false,
          child: ErrorView(
            message: l10n.foodDetailError,
            retryLabel: l10n.commonRetry,
            onRetry: controller.retry,
          ),
        ),
      );
    }

    final compactActions = MediaQuery.sizeOf(context).width < 600;
    final deleting = state.deleteStatus == FoodMutationStatus.submitting;
    final canAddToShoppingList = ref
        .watch(usableModulesProvider)
        .contains(HoomiModule.shopping.id);

    return Scaffold(
      appBar: showAppBar
          ? _buildAppBar(
              context,
              compactActions,
              l10n,
              item.name,
              ref,
              deleting: deleting,
            )
          : null,
      body: SafeArea(
        // top: false,
        child: RefreshIndicator(
          onRefresh: () => _refresh(context, ref),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: _Body(
                item: item,
                state: state,
                canAddToShoppingList: canAddToShoppingList,
                onRefreshWarnings: () => _refresh(context, ref),
                onConsume: (quantity) =>
                    controller.consumeItem(ConsumeRequest(quantity: quantity)),
                onAddBatch: (quantity) =>
                    _showBatchFormSheet(context, initialQuantity: quantity),
                onEditBatch: (batch) async {
                  await _showBatchFormSheet(context, batch: batch);
                },
                onDeleteBatch: (batch) =>
                    _showDeleteBatchSheet(context, ref, batch),
                onAddToShoppingList: () =>
                    _showAddToShoppingListSheet(context, item),
                onManageBatches: () =>
                    context.push(Routes.pantryFoodBatches_(id: itemId)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    bool compactActions,
    AppLocalizations l10n,
    String title,
    WidgetRef ref, {
    required bool deleting,
  }) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return AppBar(
      leading: const BackButton(),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      bottom: deleting
          ? const PreferredSize(
              preferredSize: Size.fromHeight(2),
              child: LinearProgressIndicator(minHeight: 2),
            )
          : null,
      actions: deleting
          ? const []
          : compactActions
          ? [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: l10n.foodDetailEditItem,
                onPressed: () => _editItem(context, ref),
              ),
              PopupMenuButton<_ItemAction>(
                tooltip: MaterialLocalizations.of(context).moreButtonTooltip,
                onSelected: (action) {
                  switch (action) {
                    case _ItemAction.history:
                      context.push(Routes.pantryFoodItemAudit_(id: itemId));
                      break;
                    case _ItemAction.delete:
                      _showDeleteItemSheet(context, ref);
                      break;
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: _ItemAction.history,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.history_outlined),
                      title: Text(l10n.foodDetailViewHistory),
                    ),
                  ),
                  PopupMenuItem(
                    value: _ItemAction.delete,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.delete_outline,
                        color: _semanticTone(context, colors.danger),
                      ),
                      title: Text(
                        l10n.foodDetailDeleteItem,
                        style: TextStyle(
                          color: _semanticTone(context, colors.danger),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ]
          : [
              IconButton(
                icon: const Icon(Icons.history_outlined),
                tooltip: l10n.foodDetailViewHistory,
                onPressed: () =>
                    context.push(Routes.pantryFoodItemAudit_(id: itemId)),
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: l10n.foodDetailEditItem,
                onPressed: () => _editItem(context, ref),
              ),
              IconButton(
                icon: Icon(
                  Icons.delete_outline,
                  color: _semanticTone(context, colors.danger),
                ),
                tooltip: l10n.foodDetailDeleteItem,
                onPressed: () => _showDeleteItemSheet(context, ref),
              ),
            ],
    );
  }

  /// The edit screen refreshes this item's detail after a save itself.
  void _editItem(BuildContext context, WidgetRef ref) {
    context.push(Routes.pantryFoodEdit_(id: itemId));
  }

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    final provider = foodDetailControllerProvider(itemId);
    await ref.read(provider.notifier).refresh();
    if (!context.mounted) return;
    if (ref.read(provider).error != null) {
      _showSnackBar(
        context,
        AppLocalizations.of(context)!.foodDetailRefreshError,
      );
    }
  }

  void _showDeleteItemSheet(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.foodDeleteItemTitle,
        description: l10n.foodDeleteItemDescription,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.commonCancel,
        onConfirm: () => ref
            .read(foodDetailControllerProvider(itemId).notifier)
            .deleteItem(),
      ),
    );
  }

  Future<bool> _showBatchFormSheet(
    BuildContext context, {
    num? initialQuantity,
    FoodItemBatchOut? batch,
  }) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _FoodBatchFormSheet(
        itemId: itemId,
        initialQuantity: initialQuantity,
        batch: batch,
      ),
    );
    return saved ?? false;
  }

  Future<void> _showAddToShoppingListSheet(
    BuildContext context,
    FoodItemOut item,
  ) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => AddToShoppingListSheet(
        name: item.name,
        unit: item.unit.toJson(),
        foodItemId: item.id,
      ),
    );
  }

  void _showDeleteBatchSheet(
    BuildContext context,
    WidgetRef ref,
    FoodItemBatchOut batch,
  ) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      useSafeArea: true,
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
        keepLabel: l10n.commonCancel,
        onConfirm: () async {
          final controller = ref.read(
            foodDetailControllerProvider(itemId).notifier,
          );
          await controller.deleteBatch(batch.id);
          if (!context.mounted) return;
          final next = ref.read(foodDetailControllerProvider(itemId));
          final success = next.batchStatus == FoodMutationStatus.success;
          controller.clearBatchFeedback();
          _showSnackBar(
            context,
            success
                ? l10n.foodDetailDeleteBatchSuccess
                : l10n.foodDetailBatchDeleteError,
          );
        },
      ),
    );
  }

  static void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

enum _ItemAction { history, delete }

class _Body extends StatelessWidget {
  const _Body({
    required this.item,
    required this.state,
    required this.canAddToShoppingList,
    required this.onRefreshWarnings,
    required this.onConsume,
    required this.onAddBatch,
    required this.onEditBatch,
    required this.onDeleteBatch,
    required this.onAddToShoppingList,
    required this.onManageBatches,
  });

  final FoodItemOut item;
  final FoodDetailState state;
  final bool canAddToShoppingList;
  final VoidCallback onManageBatches;
  final VoidCallback onRefreshWarnings;
  final Future<bool> Function(num quantity) onConsume;
  final Future<bool> Function(num quantity) onAddBatch;
  final Future<void> Function(FoodItemBatchOut batch) onEditBatch;
  final void Function(FoodItemBatchOut batch) onDeleteBatch;
  final VoidCallback onAddToShoppingList;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final unitName = l10n.foodUnitName(item.unit.name);
    final horizontalPadding = context.isExpanded
        ? HoomiSpacing.xl
        : context.isMedium
        ? HoomiSpacing.lg
        : HoomiSpacing.md;
    final isRefreshing =
        state.status == FoodDetailStatus.loading && state.detail != null;

    return CustomScrollView(
      key: PageStorageKey<String>('food-item-detail-${item.id}'),
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        if (isRefreshing)
          const SliverToBoxAdapter(
            child: LinearProgressIndicator(minHeight: 2),
          ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            HoomiSpacing.md,
            horizontalPadding,
            0,
          ),
          sliver: SliverList.list(
            children: [
              _OverviewLayout(item: item, unitName: unitName),
              if (item.warnings.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.md),
                FoodWarningBanner(
                  warnings: item.warnings,
                  onRefresh: onRefreshWarnings,
                ),
              ],
              const SizedBox(height: HoomiSpacing.md),
              _StockActionsCard(
                item: item,
                state: state,
                canAddToShoppingList: canAddToShoppingList,
                onConsume: onConsume,
                onAddBatch: onAddBatch,
                onAddToShoppingList: onAddToShoppingList,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              _BatchesHeader(
                count: item.batches.length,
                onAdd: () => onAddBatch(1),
                onManage: item.batches.isEmpty ? null : onManageBatches,
              ),
              const SizedBox(height: HoomiSpacing.sm),
            ],
          ),
        ),
        if (item.batches.isEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            sliver: SliverToBoxAdapter(
              child: _EmptyBatchesCard(onAdd: () => onAddBatch(1)),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            sliver: _BatchGrid(
              batches: item.batches,
              unitName: unitName,
              onEdit: onEditBatch,
              onDelete: onDeleteBatch,
            ),
          ),
        if (FoodProductFactsCard.hasFacts(item))
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              HoomiSpacing.xl,
              horizontalPadding,
              0,
            ),
            sliver: SliverToBoxAdapter(child: FoodProductFactsCard(item: item)),
          ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            HoomiSpacing.xl,
            horizontalPadding,
            HoomiSpacing.xl2,
          ),
          sliver: SliverToBoxAdapter(
            child: FoodPriceHistorySection(
              itemId: item.id,
              batches: item.batches,
            ),
          ),
        ),
      ],
    );
  }
}

class _OverviewLayout extends StatelessWidget {
  const _OverviewLayout({required this.item, required this.unitName});

  final FoodItemOut item;
  final String unitName;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useColumns = constraints.maxWidth >= 760 * _textScale(context);
        final overview = _ItemOverviewCard(item: item);
        final stock = _StockSnapshotCard(item: item, unitName: unitName);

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

class _ItemOverviewCard extends StatelessWidget {
  const _ItemOverviewCard({required this.item});

  final FoodItemOut item;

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
              _ItemIcon(
                icon: item.icon,
                name: item.name,
                imageURL: item.imageURL,
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.headlineSmall?.copyWith(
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
                          HoomiMetaChip(
                            icon: Icons.category_outlined,
                            label: item.category!.name,
                          ),
                        HoomiMetaChip(
                          icon: Icons.place_outlined,
                          label:
                              item.location?.name ?? l10n.foodDetailNoLocation,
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

class _ItemIcon extends StatelessWidget {
  const _ItemIcon({
    required this.icon,
    required this.name,
    required this.imageURL,
  });

  final String icon;
  final String name;
  final String imageURL;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final hasIcon = icon.isNotEmpty;
    final hasImage = imageURL.trim().isNotEmpty;
    final glyph = hasIcon
        ? Text(icon, style: textTheme.headlineMedium)
        : Text(
            name.isEmpty ? '?' : name.characters.first.toUpperCase(),
            style: textTheme.headlineSmall?.copyWith(
              color: colors.accentDeep,
              fontWeight: FontWeight.w800,
            ),
          );

    return Semantics(
      image: hasIcon || hasImage,
      excludeSemantics: hasIcon || hasImage,
      label: hasIcon || hasImage ? name : null,
      child: Container(
        width: 64,
        height: 64,
        alignment: Alignment.center,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: colors.accentSoft,
          border: Border.all(color: colors.hairlineSoft),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        ),
        child: hasImage
            ? Image.network(
                imageURL.trim(),
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => glyph,
              )
            : glyph,
      ),
    );
  }
}

class _StockSnapshotCard extends StatelessWidget {
  const _StockSnapshotCard({required this.item, required this.unitName});

  final FoodItemOut item;
  final String unitName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    final lowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;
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
                  color: lowStock
                      ? colors.warning.withValues(alpha: 0.12)
                      : colors.accentSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(
                  lowStock
                      ? Icons.inventory_2_outlined
                      : Icons.inventory_outlined,
                  color: lowStock
                      ? _semanticTone(context, colors.warning)
                      : colors.accentDeep,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.foodDetailTotalStock,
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
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.98, end: 1).animate(animation),
                child: child,
              ),
            ),
            child: FittedBox(
              key: ValueKey<num>(item.quantity),
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                formatPantryQuantityWithUnit(context, item.quantity, unitName),
                style: textTheme.displaySmall?.copyWith(
                  color: lowStock
                      ? _semanticTone(context, colors.warning)
                      : colors.ink,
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
              if (lowStock)
                _StatusChip(
                  icon: Icons.warning_amber_rounded,
                  label: l10n.foodDetailLowStock,
                  color: colors.warning,
                ),
              if (item.expiryDate != null)
                _ExpiryChip(expiryDate: item.expiryDate!),
              _NeutralStatusChip(
                icon: Icons.layers_outlined,
                label: l10n.foodDetailTotalBatches(item.batches.length),
              ),
            ],
          ),
          if (item.lowStockThreshold > 0) ...[
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.foodDetailStockThreshold(item.lowStockThreshold, unitName),
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          ],
          if (item.price != null) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              NumberFormat.simpleCurrency(locale: locale).format(item.price),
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
    final foreground = _semanticTone(context, color);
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
            Icon(icon, size: 16, color: foreground),
            const SizedBox(width: HoomiSpacing.xs),
            Flexible(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: foreground,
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

class _NeutralStatusChip extends StatelessWidget {
  const _NeutralStatusChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return _StatusChip(icon: icon, label: label, color: colors.inkMuted);
  }
}

class _ExpiryChip extends StatelessWidget {
  const _ExpiryChip({required this.expiryDate});

  final DateTime expiryDate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final days = daysUntilExpiry(expiryDate, DateTime.now());
    final locale = Localizations.localeOf(context).toString();
    final label = switch (days) {
      < 0 => l10n.foodBatchExpired,
      0 => l10n.foodBatchExpiresToday,
      1 => l10n.foodBatchExpiresTomorrow,
      <= 7 => l10n.foodBatchExpiresInDays(days),
      _ => l10n.foodBatchExpiresOn(DateFormat.yMMMd(locale).format(expiryDate)),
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

class _StockActionsCard extends StatelessWidget {
  const _StockActionsCard({
    required this.item,
    required this.state,
    required this.canAddToShoppingList,
    required this.onConsume,
    required this.onAddBatch,
    required this.onAddToShoppingList,
  });

  final FoodItemOut item;
  final FoodDetailState state;
  final bool canAddToShoppingList;
  final Future<bool> Function(num quantity) onConsume;
  final Future<bool> Function(num quantity) onAddBatch;
  final VoidCallback onAddToShoppingList;

  bool get _needsRestock {
    final lowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;
    // On the expiry day it already needs restocking (calendar days, not
    // instants, so DST and UTC-midnight values cannot shift it).
    final expired =
        item.expiryDate != null &&
        daysUntilExpiry(item.expiryDate!, DateTime.now()) <= 0;
    return lowStock || expired;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.foodDetailStockActionsSection,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: HoomiSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final useColumns =
                  constraints.maxWidth >= 720 * _textScale(context);
              final add = _ActionSurface(
                child: _Stepper(
                  mode: _StepperMode.restock,
                  available: item.quantity,
                  isSubmitting:
                      state.batchStatus == FoodMutationStatus.submitting,
                  onSubmit: onAddBatch,
                ),
              );
              final consume = _ActionSurface(
                child: item.quantity > 0
                    ? _Stepper(
                        mode: _StepperMode.consume,
                        available: item.quantity,
                        isSubmitting:
                            state.consumeStatus ==
                            FoodMutationStatus.submitting,
                        onSubmit: onConsume,
                      )
                    : const _NoStockMessage(),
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
          if (canAddToShoppingList && _needsRestock) ...[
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

/// Layout breakpoints grow with the text size so 2x text stacks instead of
/// squeezing labels into a letter-wide column.
double _textScale(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);

Color _semanticTone(BuildContext context, Color tone) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  return Theme.of(context).brightness == Brightness.light
      ? Color.lerp(tone, colors.ink, 0.65)!
      : tone;
}

Color _semanticFill(BuildContext context, Color tone) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  return Theme.of(context).brightness == Brightness.light
      ? Color.lerp(tone, colors.ink, 0.45)!
      : tone;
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
  final Future<bool> Function(num quantity) onSubmit;

  @override
  State<_Stepper> createState() => _StepperState();
}

class _StepperState extends State<_Stepper> {
  late final TextEditingController _quantityController;
  String? _error;
  Locale? _locale;
  bool _submitting = false;

  bool get _isConsume => widget.mode == _StepperMode.consume;

  // Food quantities are fractional: +/- step by one unit, any positive
  // amount can be typed. Consume starts at 1, or the whole stock when less.
  num get _initialQuantity => _isConsume && widget.available > 0
      ? math.min<num>(1, widget.available)
      : 1;

  num get _maximumQuantity => widget.available;

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.localeOf(context);
    if (_locale == locale) return;
    _locale = locale;
    final current = _parseQuantity();
    _setQuantity(current ?? _initialQuantity);
  }

  @override
  void didUpdateWidget(covariant _Stepper oldWidget) {
    super.didUpdateWidget(oldWidget);
    final quantity = _parseQuantity();
    if (_isConsume &&
        widget.available > 0 &&
        (quantity == null || quantity > widget.available)) {
      _setQuantity(_initialQuantity);
    }
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  String get _localeName => Localizations.localeOf(context).toString();

  num? _parseQuantity() {
    final quantity = parseFoodNumber(_quantityController.text, _localeName);
    if (quantity == null || quantity <= 0) return null;
    return quantity;
  }

  void _setQuantity(num quantity) {
    _quantityController.text = NumberFormat.decimalPattern(
      _localeName,
    ).format(quantity);
    _quantityController.selection = TextSelection.fromPosition(
      TextPosition(offset: _quantityController.text.length),
    );
  }

  void _bump(int direction) {
    final current = _parseQuantity() ?? _initialQuantity;
    final candidate = current + direction;
    if (candidate <= 0) return;
    _setQuantity(
      _isConsume ? math.min<num>(candidate, _maximumQuantity) : candidate,
    );
    setState(() => _error = null);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final quantity = _parseQuantity();
    if (quantity == null) {
      setState(() => _error = l10n.foodDetailQuantityRequired);
      return;
    }
    if (_isConsume && quantity > widget.available) {
      setState(() => _error = l10n.foodDetailQuantityTooLarge);
      return;
    }

    setState(() {
      _error = null;
      _submitting = true;
    });

    var success = false;
    try {
      success = await widget.onSubmit(quantity);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }

    if (!mounted || !success) return;
    _setQuantity(_initialQuantity);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final consume = widget.mode == _StepperMode.consume;
    final disabled = widget.isSubmitting || _submitting;
    final empty = consume && _maximumQuantity <= 0;
    final current = _parseQuantity();
    final minimum = (current ?? _initialQuantity) <= 1;
    final maximum =
        consume && (current ?? _maximumQuantity) >= _maximumQuantity;
    final fieldLabel = consume
        ? l10n.foodDetailConsumeQuantityLabel
        : l10n.foodDetailAddQuantityLabel;
    final actionLabel = consume
        ? l10n.foodDetailConsumeStock
        : l10n.foodDetailAddStock;
    final actionIcon = consume
        ? Icons.remove_done_outlined
        : Icons.add_box_outlined;
    final buttonTone = consume ? colors.danger : colors.success;
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final button = FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: _semanticFill(context, buttonTone),
        foregroundColor: colors.bg,
        minimumSize: const Size(0, 50),
      ),
      onPressed: disabled || empty ? null : _submit,
      child: AnimatedSwitcher(
        duration: reduceMotion
            ? Duration.zero
            : const Duration(milliseconds: 180),
        child: disabled
            ? SizedBox(
                key: const ValueKey<String>('loading'),
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: colors.bg,
                ),
              )
            : Row(
                key: const ValueKey<String>('label'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(actionIcon),
                  const SizedBox(width: HoomiSpacing.sm),
                  Flexible(child: Text(actionLabel)),
                ],
              ),
      ),
    );

    final controls = Row(
      children: [
        IconButton.filledTonal(
          tooltip: l10n.decreaseQuantityTooltip,
          icon: const Icon(Icons.remove),
          onPressed: disabled || empty || minimum ? null : () => _bump(-1),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: TextField(
            controller: _quantityController,
            textAlign: TextAlign.center,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: const [FoodNumberInputFormatter()],
            textInputAction: TextInputAction.done,
            enabled: !disabled && !empty,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(
              labelText: fieldLabel,
              errorText: _error,
              isDense: true,
            ),
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            onChanged: (_) => setState(() => _error = null),
            onSubmitted: (_) {
              if (!disabled && !empty) _submit();
            },
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          ),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        IconButton.filledTonal(
          tooltip: l10n.increaseQuantityTooltip,
          icon: const Icon(Icons.add),
          onPressed: disabled || empty || maximum ? null : () => _bump(1),
        ),
      ],
    );

    return Semantics(
      container: true,
      label: fieldLabel,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 430 * _textScale(context)) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                controls,
                const SizedBox(height: HoomiSpacing.sm),
                button,
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: controls),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(child: button),
            ],
          );
        },
      ),
    );
  }
}

class _NoStockMessage extends StatelessWidget {
  const _NoStockMessage();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Semantics(
      container: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: Row(
          children: [
            Icon(Icons.info_outline, size: 20, color: colors.inkSoft),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                l10n.foodDetailNoStockToConsume,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BatchesHeader extends StatelessWidget {
  const _BatchesHeader({
    required this.count,
    required this.onAdd,
    required this.onManage,
  });

  final int count;
  final VoidCallback onAdd;

  /// Opens the full batches screen (search, filters, table); null when
  /// there is nothing to manage.
  final VoidCallback? onManage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.foodDetailBatchesSection,
          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 2),
        Text(
          l10n.foodDetailTotalBatches(count),
          style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
        ),
      ],
    );
    final actions = Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        if (onManage != null)
          OutlinedButton.icon(
            onPressed: onManage,
            icon: const Icon(Icons.tune_outlined),
            label: Text(l10n.foodDetailManageBatches),
          ),
        FilledButton.tonalIcon(
          onPressed: onAdd,
          icon: const Icon(Icons.add),
          label: Text(l10n.foodDetailAddBatch),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600 * _textScale(context)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              title,
              const SizedBox(height: HoomiSpacing.md),
              actions,
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: title),
            const SizedBox(width: HoomiSpacing.md),
            actions,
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

  final List<FoodItemBatchOut> batches;
  final String unitName;
  final Future<void> Function(FoodItemBatchOut batch) onEdit;
  final void Function(FoodItemBatchOut batch) onDelete;

  @override
  Widget build(BuildContext context) {
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 17;
    if (context.isCompact || largeText) {
      return SliverList.separated(
        itemCount: batches.length,
        separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
        itemBuilder: (context, index) => _buildRow(batches[index]),
      );
    }

    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 410,
        mainAxisExtent: 286,
        crossAxisSpacing: HoomiSpacing.sm,
        mainAxisSpacing: HoomiSpacing.sm,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) => _buildRow(batches[index]),
        childCount: batches.length,
      ),
    );
  }

  Widget _buildRow(FoodItemBatchOut batch) {
    return FoodBatchRow(
      batch: batch,
      unitName: unitName,
      onEdit: () => onEdit(batch),
      onDelete: () => onDelete(batch),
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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final message = Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(Icons.inventory_2_outlined, color: colors.inkSoft),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Text(
                  l10n.foodDetailNoBatches,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
                ),
              ),
            ],
          );
          final button = FilledButton.tonalIcon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: Text(l10n.foodDetailAddBatch),
          );
          if (constraints.maxWidth < 500 * _textScale(context)) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                message,
                const SizedBox(height: HoomiSpacing.md),
                button,
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: message),
              const SizedBox(width: HoomiSpacing.md),
              button,
            ],
          );
        },
      ),
    );
  }
}

class _FoodBatchFormSheet extends ConsumerWidget {
  const _FoodBatchFormSheet({
    required this.itemId,
    this.initialQuantity,
    this.batch,
  });

  final String itemId;
  final num? initialQuantity;
  final FoodItemBatchOut? batch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(foodDetailControllerProvider(itemId).notifier);
    final editing = batch != null;

    return PantryBatchFormSheet(
      mode: editing
          ? PantryBatchFormMode.editBatch
          : PantryBatchFormMode.addBatch,
      kind: PantryBatchKind.food,
      initialBatch: batch,
      initialQuantity: initialQuantity,
      onBatchSubmit: (food, supplies) async {
        final request = food!;
        if (editing) {
          await controller.updateBatch(
            batch!.id,
            FoodItemBatchUpdate(
              quantity: request.quantity,
              expiryDate: request.expiryDate,
              price: request.price,
              batchNumber: request.batchNumber,
              lotNumber: request.lotNumber,
              manufacturer: request.manufacturer,
              purchaseDate: request.purchaseDate,
              notes: request.notes,
            ),
          );
        } else {
          await controller.addBatch(request);
        }
        if (!context.mounted) return;
        final state = ref.read(foodDetailControllerProvider(itemId));
        final success = state.batchStatus == FoodMutationStatus.success;
        controller.clearBatchFeedback();
        if (!success) {
          // A snackbar would sit behind the sheet; the sheet shows thrown
          // errors inline (409 = duplicate batch number) and re-enables its
          // buttons.
          throw state.batchError ?? StateError(l10n.foodDetailBatchSaveError);
        }
        final messenger = ScaffoldMessenger.of(context);
        Navigator.of(context).pop(true);
        messenger
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                editing
                    ? l10n.foodDetailUpdateBatchSuccess
                    : l10n.foodDetailAddBatchSuccess,
              ),
            ),
          );
      },
    );
  }
}
