import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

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
import '../data/food_detail_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_batch_row.dart';
import 'widgets/food_price_history_section.dart';
import 'widgets/food_warning_banner.dart';

class FoodItemDetailScreen extends ConsumerWidget {
  const FoodItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
        controller.clearConsumeFeedback();
        if (!context.mounted) return;
        _showSnackBar(context, l10n.foodConsumeError);
      }
    });

    if (state.status == FoodDetailStatus.loading && state.detail == null) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.foodDetailLoading,
            semanticsLabel: l10n.foodDetailLoading,
          ),
        ),
      );
    }

    if (state.status == FoodDetailStatus.notFound) {
      return Scaffold(
        body: SafeArea(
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

    if (state.status == FoodDetailStatus.failure && state.detail == null) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.foodDetailError,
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
            icon: const Icon(Icons.history_outlined),
            tooltip: l10n.foodDetailViewHistory,
            onPressed: () =>
                context.push(Routes.pantryFoodItemAudit_(id: itemId)),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.foodDetailEditItem,
            onPressed: () async {
              await context.push(Routes.pantryFoodEdit_(id: itemId));
              if (!context.mounted) return;
              await _refresh(context, ref);
            },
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
      ),
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          onRefresh: () => _refresh(context, ref),
          notificationPredicate: (notification) => true,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: _Body(
                item: item,
                state: state,
                onRefreshWarnings: () => _refresh(context, ref),
                onConsume: (quantity) =>
                    controller.consumeItem(ConsumeRequest(quantity: quantity)),
                onAddBatch: (quantity) =>
                    _showBatchFormSheet(context, initialQuantity: quantity),
                onEditBatch: (batch) =>
                    _showBatchFormSheet(context, batch: batch),
                onDeleteBatch: (batch) =>
                    _showDeleteBatchSheet(context, ref, batch),
              ),
            ),
          ),
        ),
      ),
    );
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

  void _showBatchFormSheet(
    BuildContext context, {
    num? initialQuantity,
    FoodItemBatchOut? batch,
  }) {
    showModalBottomSheet<void>(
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

class _Body extends StatelessWidget {
  const _Body({
    required this.item,
    required this.state,
    required this.onRefreshWarnings,
    required this.onConsume,
    required this.onAddBatch,
    required this.onEditBatch,
    required this.onDeleteBatch,
  });

  final FoodItemOut item;
  final FoodDetailState state;
  final VoidCallback onRefreshWarnings;
  final Future<bool> Function(num quantity) onConsume;
  final void Function(num quantity) onAddBatch;
  final void Function(FoodItemBatchOut batch) onEditBatch;
  final void Function(FoodItemBatchOut batch) onDeleteBatch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final expanded = context.isExpanded;
    final unitName = l10n.foodUnitName(item.unit.name);
    final horizontalPadding = expanded
        ? HoomiSpacing.xl
        : context.isMedium
        ? HoomiSpacing.lg
        : HoomiSpacing.md;
    final hero = _HeroCard(item: item);
    final stock = _StockStatusCard(item: item, unitName: unitName);
    final top = expanded
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: hero),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(child: stock),
            ],
          )
        : Column(
            children: [
              hero,
              const SizedBox(height: HoomiSpacing.md),
              stock,
            ],
          );

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            HoomiSpacing.md,
            horizontalPadding,
            0,
          ),
          sliver: SliverList.list(
            children: [
              top,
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
                onConsume: onConsume,
                onAddBatch: onAddBatch,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              _BatchesHeader(count: item.batches.length),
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
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            HoomiSpacing.xl,
            horizontalPadding,
            HoomiSpacing.xl2,
          ),
          sliver: SliverToBoxAdapter(
            child: FoodPriceHistorySection(batches: item.batches),
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.item});

  final FoodItemOut item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ItemIcon(icon: item.icon, name: item.name),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    if (item.category != null)
                      _MetaChip(
                        icon: Icons.category_outlined,
                        label: item.category!.name,
                      ),
                    _MetaChip(
                      icon: Icons.place_outlined,
                      label: item.location?.name ?? l10n.foodDetailNoLocation,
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
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          ],
        ],
      ),
    );
  }
}

class _ItemIcon extends StatelessWidget {
  const _ItemIcon({required this.icon, required this.name});

  final String icon;
  final String name;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final hasIcon = icon.isNotEmpty;

    return Semantics(
      image: hasIcon,
      excludeSemantics: hasIcon,
      label: hasIcon ? name : null,
      child: Container(
        width: 56,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.accentSoft,
          border: Border.all(color: colors.hairlineSoft),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: hasIcon
            ? Text(icon, style: textTheme.headlineSmall)
            : Text(
                name.isEmpty ? '?' : name.characters.first.toUpperCase(),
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
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final foreground = colors.inkSoft;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 260),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: foreground),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}

class _StockStatusCard extends StatelessWidget {
  const _StockStatusCard({required this.item, required this.unitName});

  final FoodItemOut item;
  final String unitName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    final quantity = NumberFormat.decimalPattern(locale).format(item.quantity);
    final lowStock =
        item.lowStockThreshold > 0 && item.quantity < item.lowStockThreshold;

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.foodDetailTotalStock,
            style: textTheme.labelMedium?.copyWith(
              color: colors.inkSoft,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              '$quantity $unitName',
              style: textTheme.displaySmall?.copyWith(
                color: lowStock
                    ? _semanticTone(context, colors.warning)
                    : colors.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.xs,
            children: [
              if (lowStock)
                _StatusChip(
                  icon: Icons.warning_amber_rounded,
                  label: l10n.foodDetailLowStock,
                  color: colors.warning,
                ),
              if (item.expiryDate != null)
                _ExpiryChip(expiryDate: item.expiryDate!),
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
              style: textTheme.bodyMedium?.copyWith(
                color: colors.inkSoft,
                fontWeight: FontWeight.w600,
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
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          border: Border.all(color: color.withValues(alpha: 0.35)),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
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
    required this.onConsume,
    required this.onAddBatch,
  });

  final FoodItemOut item;
  final FoodDetailState state;
  final Future<bool> Function(num quantity) onConsume;
  final void Function(num quantity) onAddBatch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final expanded = context.isExpanded;
    final add = _Stepper(
      mode: _StepperMode.restock,
      available: item.quantity,
      isSubmitting: state.batchStatus == FoodMutationStatus.submitting,
      onSubmit: (quantity) {
        onAddBatch(quantity);
        return Future.value(true);
      },
    );
    final consume = item.quantity > 0
        ? _Stepper(
            mode: _StepperMode.consume,
            available: item.quantity,
            isSubmitting: state.consumeStatus == FoodMutationStatus.submitting,
            onSubmit: onConsume,
          )
        : const _NoStockMessage();
    final body = expanded
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: add),
              const SizedBox(width: HoomiSpacing.xl),
              Expanded(child: consume),
            ],
          )
        : Column(
            children: [
              add,
              const SizedBox(height: HoomiSpacing.lg),
              consume,
            ],
          );

    return HoomiCard(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.foodDetailStockActionsSection,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colors.inkSoft,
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

num? _parseLocalizedNumber(BuildContext context, String raw) {
  final value = raw.trim();
  if (value.isEmpty) return null;
  try {
    final parsed = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    ).parse(value);
    return parsed == parsed.truncateToDouble() ? parsed.toInt() : parsed;
  } on FormatException {
    final parsed = num.tryParse(value);
    return parsed == null || parsed != parsed.truncateToDouble()
        ? parsed
        : parsed.toInt();
  }
}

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
  bool _initialized = false;

  bool get _isConsume => widget.mode == _StepperMode.consume;

  num get _stepQuantity =>
      _isConsume && widget.available > 0 && widget.available < 1
      ? widget.available < 0.1
            ? widget.available
            : 0.1
      : 1;

  num get _minimumQuantity => _stepQuantity;

  num get _initialQuantity =>
      _isConsume && widget.available > 0 && widget.available < 1
      ? widget.available
      : 1;

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _setQuantity(_initialQuantity);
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

  num? _parseQuantity() {
    final quantity = _parseLocalizedNumber(context, _quantityController.text);
    if (quantity == null || quantity <= 0 || !quantity.isFinite) return null;
    return quantity;
  }

  void _setQuantity(num quantity) {
    _quantityController.text = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    ).format(quantity);
    _quantityController.selection = TextSelection.fromPosition(
      TextPosition(offset: _quantityController.text.length),
    );
  }

  void _bump(int direction) {
    final current = _parseQuantity() ?? _minimumQuantity;
    final candidate = current + direction * _stepQuantity;
    final next = _isConsume
        ? candidate.clamp(_minimumQuantity, widget.available)
        : candidate.clamp(_minimumQuantity, double.infinity);
    _setQuantity(next);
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
    setState(() => _error = null);
    final success = await widget.onSubmit(quantity);
    if (!mounted || !success) return;
    _setQuantity(_initialQuantity);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final consume = widget.mode == _StepperMode.consume;
    final disabled = widget.isSubmitting;
    final empty = consume && widget.available <= 0;
    final current = _parseQuantity();
    final minimum = (current ?? _minimumQuantity) <= _minimumQuantity;
    final maximum =
        consume && (current ?? widget.available) >= widget.available;
    final fieldLabel = consume
        ? l10n.foodDetailConsumeQuantityLabel
        : l10n.foodDetailAddQuantityLabel;
    final buttonTone = consume ? colors.danger : colors.success;
    final button = FilledButton.icon(
      icon: Icon(consume ? Icons.remove_done_outlined : Icons.add_box_outlined),
      label: Text(
        consume ? l10n.foodDetailConsumeStock : l10n.foodDetailAddStock,
      ),
      style: FilledButton.styleFrom(
        backgroundColor: _semanticFill(context, buttonTone),
        foregroundColor: colors.bg,
        minimumSize: const Size(0, 48),
      ),
      onPressed: disabled || empty ? null : _submit,
    );
    final controls = Row(
      children: [
        IconButton.filledTonal(
          tooltip: l10n.decreaseQuantityTooltip,
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: disabled || empty || minimum ? null : () => _bump(-1),
        ),
        Expanded(
          child: TextField(
            controller: _quantityController,
            textAlign: TextAlign.center,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            enabled: !disabled && !empty,
            decoration: InputDecoration(
              labelText: fieldLabel,
              errorText: _error,
              isDense: true,
            ),
            style: textTheme.titleMedium,
            onChanged: (_) => setState(() => _error = null),
          ),
        ),
        IconButton.filledTonal(
          tooltip: l10n.increaseQuantityTooltip,
          icon: const Icon(Icons.add_circle_outline),
          onPressed: disabled || empty || maximum ? null : () => _bump(1),
        ),
      ],
    );

    return Semantics(
      container: true,
      label: fieldLabel,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 420) {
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
              button,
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

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: 18, color: colors.inkSoft),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              l10n.foodDetailNoStockToConsume,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          ),
        ],
      ),
    );
  }
}

class _BatchesHeader extends StatelessWidget {
  const _BatchesHeader({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.foodDetailBatchesSection,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 2),
        Text(
          l10n.foodDetailTotalBatches(count),
          style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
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

  final List<FoodItemBatchOut> batches;
  final String unitName;
  final void Function(FoodItemBatchOut batch) onEdit;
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
    if (context.isExpanded) {
      return SliverGrid(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 290,
          mainAxisExtent: 280,
          crossAxisSpacing: HoomiSpacing.sm,
          mainAxisSpacing: HoomiSpacing.sm,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => _buildRow(batches[index]),
          childCount: batches.length,
        ),
      );
    }
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 280,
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
              Icon(Icons.inventory_2_outlined, color: colors.inkSoft),
              const SizedBox(width: HoomiSpacing.sm),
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
          if (constraints.maxWidth < 460) {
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
          FoodItemDetailScreen._showSnackBar(
            context,
            l10n.foodDetailBatchSaveError,
          );
          return;
        }
        final messenger = ScaffoldMessenger.of(context);
        Navigator.of(context).pop();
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
