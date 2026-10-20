import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_quantity_format.dart';
import '../../../core/pantry/widgets/pantry_batch_card.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../food/ui/expiry_format.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../../shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import '../data/supplies_detail_controller.dart';
import '../models/supplies_models.dart';
import 'widgets/supplies_formatters.dart';

/// Supply detail (`FoodDetail` pattern, `hoomi-details1.jsx:134-173`, with a
/// stock bar hero): glass top bar (back, edit, overflow), [DetailLayout] with
/// the icon hero, name, stock bar, low-stock banner and quick actions, then
/// "How much is left", Details and the stock batches.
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

    // Consume feedback. Using the last one up offers "Add to list" (no
    // silent write into the shopping module).
    ref.listen(provider.select((state) => state.consumeStatus), (prev, next) {
      if (!context.mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      if (next == SuppliesMutationStatus.success) {
        final item = ref.read(provider).detail;
        final usedUp = item != null && item.quantity <= 0;
        final canShop = ref
            .read(usableModulesProvider)
            .contains(HoomiModule.shopping.id);
        final queued = controller.lastWriteQueued;
        messenger
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                queued
                    ? l10n.savedOfflineWillSync
                    : usedUp
                    ? l10n.supplyDetailUsedUp(item.name)
                    : l10n.pantrySuppliesConsumeSuccess,
              ),
              action: usedUp && canShop && !queued
                  ? SnackBarAction(
                      label: l10n.pantryAddToShoppingListAction,
                      onPressed: () =>
                          _showAddToShoppingListSheet(context, item),
                    )
                  : null,
            ),
          );
      } else if (next == SuppliesMutationStatus.failure) {
        messenger
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.pantrySuppliesConsumeError)),
          );
      }
    });

    // State guard cascade
    if (state.status == SuppliesDetailStatus.loading && state.detail == null) {
      return _stateScaffold(
        context,
        LoadingView(
          message: l10n.pantrySuppliesDetailLoading,
          semanticsLabel: l10n.pantrySuppliesDetailLoading,
        ),
      );
    }

    if (state.status == SuppliesDetailStatus.notFound) {
      return _stateScaffold(
        context,
        EmptyStateView(
          icon: Icons.search_off_outlined,
          title: l10n.pantrySuppliesDetailNotFound,
          subtitle: l10n.pantrySuppliesDetailNotFoundBody,
          action: HButton(
            label: l10n.pantrySuppliesDetailGoBack,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
      );
    }

    if (state.status == SuppliesDetailStatus.failure && state.detail == null) {
      return _stateScaffold(
        context,
        ErrorView(
          message: l10n.pantrySuppliesDetailError,
          retryLabel: l10n.commonRetry,
          onRetry: controller.retry,
        ),
      );
    }

    final item = state.detail!;
    final canAddToShoppingList = ref
        .watch(usableModulesProvider)
        .contains(HoomiModule.shopping.id);
    final restocking = state.restockStatus == SuppliesMutationStatus.submitting;
    final consuming = state.consumeStatus == SuppliesMutationStatus.submitting;
    final busy = restocking || consuming;
    final unitName = pantryUnitLabel(l10n, item.unit);
    // Same fill/tone/hue as the list card ([SupplyItemCard]).
    final fill = supplyStockFraction(item.quantity, item.lowStockThreshold);
    final stockTone = supplyStockTone(item.quantity, item.lowStockThreshold);
    final g = context.glass;

    final location = item.location?.name ?? l10n.pantrySuppliesDetailNoLocation;
    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HeroBox(
          hue: HoomiModule.supplies.hue,
          icon: Icons.inventory_2_rounded,
          height: 190,
          child: item.icon.isEmpty
              ? null
              : Center(
                  child: Text(item.icon, style: const TextStyle(fontSize: 80)),
                ),
        ),
        HeroTitle(
          title: item.name,
          subtitle:
              '$location · ${formatPantryQuantityWithUnit(context, item.quantity, unitName)}',
          chips: [
            if (item.category != null)
              HPill(label: item.category!.name, icon: Icons.category_rounded),
          ],
        ),
        if (fill != null) ...[
          const SizedBox(height: 16),
          HBar(
            value: fill,
            hue: supplyStockHue(stockTone),
            semanticLabel: l10n.supplyDetailStockLevel,
          ),
        ],
        if (stockTone != null)
          HBanner(
            tone: stockTone,
            icon: Icons.inventory_2_rounded,
            title: l10n.pantrySuppliesLowStockChip,
            subtitle: l10n.pantrySuppliesDetailStockThreshold(
              item.lowStockThreshold,
              unitName,
            ),
            actionLabel: canAddToShoppingList
                ? l10n.pantryAddToShoppingListAction
                : null,
            onAction: () => _showAddToShoppingListSheet(context, item),
          ),
        HActions(
          actions: [
            HAction(
              label: l10n.suppliesRestockAction,
              icon: Icons.add_box_rounded,
              onTap: () {
                if (busy) return;
                _showBatchSheet(context, PantryBatchFormMode.restock);
              },
            ),
            if (item.quantity > 0)
              HAction(
                label: l10n.pantrySuppliesConsumeCta,
                icon: Icons.remove_done_rounded,
                onTap: () {
                  if (!busy) _showConsumeSheet(context, item, controller);
                },
              ),
            HAction(
              label: l10n.pantrySuppliesDetailAddBatch,
              icon: Icons.playlist_add_rounded,
              onTap: () =>
                  _showBatchSheet(context, PantryBatchFormMode.addBatch),
            ),
          ],
        ),
      ],
    );

    final expiry = item.expiryDate == null
        ? null
        : DateTime.tryParse(item.expiryDate!);
    final expiryDays = expiry == null
        ? null
        : DateUtils.dateOnly(
            expiry,
          ).difference(DateUtils.dateOnly(DateTime.now())).inDays;
    final facts = [
      HFact(
        label: l10n.category,
        value: item.category?.name ?? l10n.pantrySuppliesTotalCategoryNone,
        icon: Icons.category_rounded,
      ),
      HFact(
        label: l10n.supplyDetailKeptIn,
        value: location,
        icon: Icons.place_rounded,
      ),
      HFact(
        label: l10n.supplyDetailRunningLowAt,
        value: item.lowStockThreshold > 0
            ? formatPantryQuantityWithUnit(
                context,
                item.lowStockThreshold,
                unitName,
              )
            : null,
        icon: Icons.notifications_rounded,
      ),
      if (expiryDays != null)
        HFact(
          label: l10n.supplyDetailNextExpiry,
          value: expiryLabel(expiryDays, l10n),
          icon: Icons.event_rounded,
        ),
      if (item.price != null)
        HFact(
          label: l10n.pantrySuppliesPriceLabel,
          value: formatSupplyPrice(
            context,
            item.price,
            unavailable: l10n.foodAuditNotAvailable,
          ),
          icon: Icons.sell_rounded,
        ),
      HFact(
        label: l10n.pantrySuppliesDetailBatchesSection,
        value: l10n.pantrySuppliesDetailTotalBatches(item.batches.length),
        icon: Icons.layers_rounded,
      ),
    ];

    final body = <Widget>[
      SecTitle(title: l10n.supplyDetailHowMuchLeft),
      GlassCard(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            HIconButton(
              icon: Icons.remove_rounded,
              label: l10n.decreaseQuantityTooltip,
              onPressed: busy || item.quantity <= 0
                  ? null
                  : () => controller.consumeItem(
                      const SupplyConsumeRequest(quantity: 1),
                    ),
            ),
            Expanded(
              child: Column(
                children: [
                  Text(
                    formatSupplyQuantity(context, item.quantity),
                    textAlign: TextAlign.center,
                    style: hText(context, 30, weight: FontWeight.w800),
                  ),
                  Text(
                    unitName,
                    textAlign: TextAlign.center,
                    style: hText(context, 14, color: g.inkSoft),
                  ),
                ],
              ),
            ),
            HIconButton(
              icon: Icons.add_rounded,
              label: l10n.increaseQuantityTooltip,
              onPressed: busy
                  ? null
                  : () => controller.restockItem(
                      const SupplyRestockRequest(quantity: 1),
                    ),
            ),
          ],
        ),
      ),
      SecTitle(title: l10n.supplyDetailDetails),
      HFacts(facts: facts),
      if (item.description.isNotEmpty || item.notes.isNotEmpty) ...[
        const SizedBox(height: 10),
        GlassCard(
          flat: true,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (item.description.isNotEmpty)
                Text(
                  item.description,
                  style: hText(context, 15.5, height: 1.4),
                ),
              if (item.description.isNotEmpty && item.notes.isNotEmpty)
                const SizedBox(height: 8),
              if (item.notes.isNotEmpty)
                Text(
                  item.notes,
                  style: hText(context, 14.5, color: g.inkSoft, height: 1.4),
                ),
            ],
          ),
        ),
      ],
      SecTitle(
        title: l10n.pantrySuppliesDetailBatchesSection,
        actionLabel: l10n.pantrySuppliesDetailAddBatch,
        onAction: () => _showBatchSheet(context, PantryBatchFormMode.addBatch),
      ),
      if (item.batches.isEmpty)
        GlassCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.inventory_2_rounded, color: g.inkMuted),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.pantrySuppliesDetailNoBatches,
                  style: hText(context, 15, color: g.inkSoft),
                ),
              ),
            ],
          ),
        )
      else
        for (final (i, batch) in item.batches.indexed)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : 10),
            child: PantryBatchCard(
              batch: batch,
              unitName: unitName,
              onEdit: () => _showBatchSheet(
                context,
                PantryBatchFormMode.editBatch,
                batch: batch,
              ),
              onDelete: () => _showDeleteBatchSheet(context, batch.id),
            ),
          ),
    ];

    final overflow = PopupMenuButton<_MenuAction>(
      tooltip: l10n.commonMore,
      icon: Icon(Icons.more_horiz_rounded, color: g.ink),
      onSelected: (value) {
        switch (value) {
          case _MenuAction.addBatch:
            _showBatchSheet(context, PantryBatchFormMode.addBatch);
          case _MenuAction.delete:
            _showDeleteItemSheet(context, ref);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _MenuAction.addBatch,
          child: _MenuRow(
            Icons.playlist_add_rounded,
            l10n.pantrySuppliesDetailAddBatch,
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: _MenuAction.delete,
          child: _MenuRow(
            Icons.delete_outline,
            l10n.pantrySuppliesDeleteItemMenu,
            color: Theme.of(context).colorScheme.error,
          ),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: controller.refresh,
        top: showAppBar
            ? GlassTopBar(
                leading: TopBarLeading.back,
                actions: [
                  HIconButton(
                    icon: Icons.edit_rounded,
                    label: l10n.pantrySuppliesEditItemMenu,
                    onPressed: () => _editItem(context, item),
                  ),
                  overflow,
                ],
              )
            : null,
        children: [
          if (state.isRefreshing || busy)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          DetailLayout(hero: hero, body: body),
        ],
      ),
    );
  }

  Widget _stateScaffold(BuildContext context, Widget body) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          if (showAppBar)
            const GlassTopBar(leading: TopBarLeading.back, actions: []),
          Expanded(
            child: LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: box.maxHeight),
                  child: Center(child: body),
                ),
              ),
            ),
          ),
        ],
      ),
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
      builder: (_) => AddToShoppingListSheet(
        name: item.name,
        unit: item.unit.toJson(),
        suppliesItemId: item.id,
      ),
    );
  }

  void _showDeleteItemSheet(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    ConfirmDeleteSheet.show(
      context,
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
      builder: (_) => _BatchSheet(itemId: itemId, mode: mode, batch: batch),
    );
  }

  void _showConsumeSheet(
    BuildContext context,
    SupplyItemOut item,
    SuppliesDetailController controller,
  ) {
    final isSubmitting =
        ProviderScope.containerOf(
          context,
          listen: false,
        ).read(suppliesDetailControllerProvider(itemId)).consumeStatus ==
        SuppliesMutationStatus.submitting;
    showGlassSheet<void>(
      context,
      title: AppLocalizations.of(context)!.pantrySuppliesConsumeCta,
      builder: (sheetContext) => _Stepper(
        available: item.quantity,
        isSubmitting: isSubmitting,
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
    ConfirmDeleteSheet.show(
      context,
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
    );
  }
}

enum _MenuAction { addBatch, delete }

class _MenuRow extends StatelessWidget {
  const _MenuRow(this.icon, this.label, {this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        // Flexible: long German labels wrap inside the menu's max width.
        Flexible(
          child: Text(label, style: TextStyle(color: color)),
        ),
      ],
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
    final disabled = widget.isSubmitting || _submitting;
    final current = _parseQuantity() ?? _minimum;
    final minimumReached = current <= _minimum;
    final maximumReached = current >= widget.available;
    final noStock = widget.available <= 0;

    return Semantics(
      container: true,
      label: l10n.pantrySuppliesConsumeQtyLabel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              HIconButton(
                icon: Icons.remove_rounded,
                label: l10n.decreaseQuantityTooltip,
                onPressed: disabled || noStock || minimumReached
                    ? null
                    : () => _bump(-1),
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
                  style: hText(context, 20, weight: FontWeight.w800),
                  onChanged: (_) {
                    if (_error != null) setState(() => _error = null);
                  },
                  onSubmitted: (_) => _submit(),
                ),
              ),
              const SizedBox(width: 8),
              HIconButton(
                icon: Icons.add_rounded,
                label: l10n.increaseQuantityTooltip,
                onPressed: disabled || noStock || maximumReached
                    ? null
                    : () => _bump(1),
              ),
            ],
          ),
          const SizedBox(height: 16),
          HButton.danger(
            full: true,
            icon: Icons.remove_done_rounded,
            label: l10n.pantrySuppliesConsumeCta,
            onPressed: disabled || noStock ? null : _submit,
          ),
        ],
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
