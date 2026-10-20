import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/pantry/pantry_quantity_format.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/utils/calendar_days.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../locations/data/locations_repository.dart';
import '../../locations/models/location_models.dart';
import '../../recipes/models/recipe_models.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../../shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import '../data/food_detail_controller.dart';
import '../data/food_recipe_matches_provider.dart';
import '../models/food_models.dart';
import 'expiry_format.dart';
import 'widgets/food_batch_row.dart';
import 'widgets/food_location_picker.dart';
import 'widgets/food_number_input.dart';
import 'widgets/food_price_history_section.dart';
import 'widgets/food_product_facts_card.dart';
import 'widgets/food_warning_banner.dart';

/// Food detail (`FoodDetail`, `hoomi-details1.jsx:134-173`): photo hero,
/// name with "kept in · quantity", expiry banner, quick actions (Used it /
/// Buy more / Move / Throw away), "How much is left" (consume + add stock
/// steppers), Details facts, Packs (batches), product facts, price history
/// and "Cook it" (recipes using this food).
class FoodItemDetailScreen extends ConsumerStatefulWidget {
  const FoodItemDetailScreen({
    super.key,
    required this.itemId,
    required this.showAppBar,
  });

  final String itemId;
  final bool showAppBar;

  @override
  ConsumerState<FoodItemDetailScreen> createState() =>
      _FoodItemDetailScreenState();
}

class _FoodItemDetailScreenState extends ConsumerState<FoodItemDetailScreen> {
  /// A quick action (used it, throw away, move) is in flight.
  bool _busy = false;

  String get itemId => widget.itemId;

  @override
  Widget build(BuildContext context) {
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
      return _stateScaffold(
        LoadingView(
          message: l10n.foodDetailLoading,
          semanticsLabel: l10n.foodDetailLoading,
        ),
      );
    }

    if (state.status == FoodDetailStatus.notFound) {
      return _stateScaffold(
        EmptyStateView(
          icon: Icons.search_off_outlined,
          title: l10n.foodDetailNotFound,
          subtitle: l10n.foodDetailNotFoundBody,
          actionLabel: l10n.foodDetailGoBack,
          onAction: () => Navigator.of(context).maybePop(),
        ),
      );
    }

    if (item == null) {
      return _stateScaffold(
        ErrorView(
          message: l10n.foodDetailError,
          retryLabel: l10n.commonRetry,
          onRetry: controller.retry,
        ),
      );
    }

    final deleting = state.deleteStatus == FoodMutationStatus.submitting;
    final isRefreshing =
        state.status == FoodDetailStatus.loading && state.detail != null;
    final usable = ref.watch(usableModulesProvider);
    final canShop = usable.contains(HoomiModule.shopping.id);
    final canCook = usable.contains(HoomiModule.recipes.id);
    final unitName = l10n.foodUnitName(item.unit.name);
    final amount = formatPantryQuantityWithUnit(
      context,
      item.quantity,
      unitName,
    );
    final days = item.expiryDate == null
        ? null
        : daysUntilExpiry(item.expiryDate!, DateTime.now());
    final inStock = item.quantity > 0;

    final Widget? banner = days == null || days > 3 || !inStock
        ? null
        : HBanner(
            tone: expiryTone(days),
            icon: days < 0 ? Icons.error_rounded : Icons.schedule_rounded,
            title: switch (days) {
              < 0 => l10n.foodDetailExpiredTitle,
              0 => l10n.foodDetailUseItToday,
              1 => l10n.foodDetailUseItTomorrow,
              _ => l10n.foodDetailUseItInDays(days),
            },
            // "Freeze it" (design) needs a freezer storage type, which
            // locations don't have — omitted (D8).
            subtitle: days < 0 ? l10n.foodDetailExpiredBody : null,
            actionLabel: days < 0 ? l10n.foodDetailThrowAway : null,
            onAction: days < 0 ? () => _throwAway(item, amount) : null,
          );

    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: _sections([
        _FoodHero(item: item),
        HeroTitle(
          title: item.name,
          subtitle:
              '${item.location?.name ?? l10n.foodDetailNoLocation} · $amount',
        ),
        ?banner,
        if (item.warnings.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: FoodWarningBanner(
              warnings: item.warnings,
              onRefresh: () => _refresh(context),
            ),
          ),
        _ActionRows(
          busy: _busy,
          actions: [
            if (inStock)
              HAction(
                label: l10n.foodDetailUsedIt,
                icon: Icons.restaurant_rounded,
                onTap: () => _useOne(item),
              ),
            if (canShop)
              HAction(
                label: l10n.foodDetailBuyMore,
                icon: Icons.add_shopping_cart_rounded,
                onTap: () => _showAddToShoppingListSheet(context, item),
              ),
            HAction(
              label: l10n.foodDetailMove,
              icon: Icons.drive_file_move_rounded,
              onTap: () => _move(item),
            ),
            if (inStock)
              HAction(
                label: l10n.foodDetailThrowAway,
                icon: Icons.delete_rounded,
                onTap: () => _throwAway(item, amount),
              ),
          ],
        ),
      ]),
    );

    final body = <Widget>[
      SecTitle(title: l10n.foodDetailHowMuchLeft),
      _StockActionsCard(
        item: item,
        state: state,
        amount: amount,
        unitName: unitName,
        canAddToShoppingList: canShop,
        onConsume: (quantity) =>
            controller.consumeItem(ConsumeRequest(quantity: quantity)),
        onAddBatch: (quantity) =>
            _showBatchFormSheet(context, initialQuantity: quantity),
        onAddToShoppingList: () => _showAddToShoppingListSheet(context, item),
      ),
      SecTitle(title: l10n.foodDetailDetailsSection),
      _DetailsFacts(item: item, unitName: unitName, days: days),
      SecTitle(title: l10n.foodDetailPacks),
      _Packs(
        onManage: () => context.push(Routes.pantryFoodBatches_(id: itemId)),
        batches: item.batches,
        unitName: unitName,
        onAdd: () => _showBatchFormSheet(context, initialQuantity: 1),
        onEdit: (batch) => _showBatchFormSheet(context, batch: batch),
        onDelete: (batch) => _showDeleteBatchSheet(context, batch),
      ),
      if (FoodProductFactsCard.hasFacts(item)) FoodProductFactsCard(item: item),
      FoodPriceHistorySection(itemId: item.id, batches: item.batches),
      if (canCook) _CookIt(item: item),
    ];

    final overflow = PopupMenuButton<_ItemAction>(
      tooltip: l10n.commonMore,
      icon: Icon(Icons.more_horiz_rounded, color: context.glass.ink),
      onSelected: (action) {
        switch (action) {
          case _ItemAction.history:
            context.push(Routes.pantryFoodItemAudit_(id: itemId));
          case _ItemAction.delete:
            _showDeleteItemSheet(context);
        }
      },
      itemBuilder: (context) {
        final danger = Theme.of(context).colorScheme.error;
        return [
          PopupMenuItem(
            value: _ItemAction.history,
            child: Row(
              children: [
                const Icon(Icons.history_rounded, size: 20),
                const SizedBox(width: 12),
                Flexible(child: Text(l10n.foodDetailViewHistory)),
              ],
            ),
          ),
          PopupMenuItem(
            value: _ItemAction.delete,
            child: Row(
              children: [
                Icon(Icons.delete_outline_rounded, size: 20, color: danger),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    l10n.foodDetailDeleteItem,
                    style: TextStyle(color: danger),
                  ),
                ),
              ],
            ),
          ),
        ];
      },
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: () => _refresh(context),
        top: widget.showAppBar
            ? GlassTopBar(
                leading: TopBarLeading.back,
                actions: deleting
                    ? const []
                    : [
                        HIconButton(
                          icon: Icons.edit_rounded,
                          label: l10n.foodDetailEditItem,
                          onPressed: () =>
                              context.push(Routes.pantryFoodEdit_(id: itemId)),
                        ),
                        overflow,
                      ],
              )
            : null,
        children: [
          if (deleting || isRefreshing)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          DetailLayout(hero: hero, body: _sections(body)),
        ],
      ),
    );
  }

  /// One screen-reader node per section: without a boundary the whole page
  /// merges into a single label.
  static List<Widget> _sections(List<Widget> children) => [
    for (final child in children) Semantics(container: true, child: child),
  ];

  Widget _stateScaffold(Widget child) => Scaffold(
    backgroundColor: Colors.transparent,
    body: Column(
      children: [
        if (widget.showAppBar)
          const GlassTopBar(leading: TopBarLeading.back, actions: []),
        Expanded(
          child: SafeArea(top: !widget.showAppBar, child: child),
        ),
      ],
    ),
  );

  Future<void> _refresh(BuildContext context) async {
    final provider = foodDetailControllerProvider(itemId);
    ref.invalidate(foodRecipeMatchesProvider);
    await ref.read(provider.notifier).refresh();
    if (!context.mounted) return;
    if (ref.read(provider).error != null) {
      _showSnackBar(
        context,
        AppLocalizations.of(context)!.foodDetailRefreshError,
      );
    }
  }

  /// "Used it": consumes one unit (or what is left when less) the way the
  /// Consume stepper does — the server takes it from the oldest-expiring
  /// batch.
  Future<void> _useOne(FoodItemOut item) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      final done = await ref
          .read(foodDetailControllerProvider(itemId).notifier)
          .consumeItem(
            ConsumeRequest(quantity: math.min<num>(1, item.quantity)),
          );
      if (done && mounted) {
        _afterConsume(item, l10n.foodDetailUsedUp(item.name));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// "Throw away": after a confirmation, consumes the whole remaining stock.
  /// The item itself stays (Delete is in the overflow menu).
  Future<void> _throwAway(FoodItemOut item, String amount) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_rounded,
      title: l10n.foodDetailThrowAwayTitle,
      description: l10n.foodDetailThrowAwayBody(amount),
      destructiveLabel: l10n.foodDetailThrowAway,
      keepLabel: l10n.commonCancel,
    );
    if (!confirmed || !mounted) return;
    setState(() => _busy = true);
    try {
      final done = await ref
          .read(foodDetailControllerProvider(itemId).notifier)
          .consumeItem(ConsumeRequest(quantity: item.quantity));
      if (done && mounted) {
        _afterConsume(item, l10n.foodDetailThrownAway(item.name));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// When the stock reached 0: a snackbar whose action opens the
  /// add-to-shopping sheet (no silent cross-module write).
  void _afterConsume(FoodItemOut item, String usedUpMessage) {
    final left =
        ref.read(foodDetailControllerProvider(itemId)).detail?.quantity ?? 0;
    if (left > 0) return;
    final l10n = AppLocalizations.of(context)!;
    final canShop = ref
        .read(usableModulesProvider)
        .contains(HoomiModule.shopping.id);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(usedUpMessage),
          action: canShop
              ? SnackBarAction(
                  label: l10n.foodDetailAddToShopping,
                  onPressed: () {
                    if (mounted) _showAddToShoppingListSheet(context, item);
                  },
                )
              : null,
        ),
      );
  }

  /// "Move": pick another location, then the same full PUT the edit form
  /// sends (every field from the loaded item; product facts left out so the
  /// server keeps them).
  Future<void> _move(FoodItemOut item) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      final List<LocationSummary> locations;
      try {
        locations = await ref
            .read(locationsRepositoryProvider)
            .fetchLocations();
      } catch (_) {
        if (mounted) _showSnackBar(context, l10n.locationsLoadError);
        return;
      }
      if (!mounted) return;
      final picked = await FoodLocationPicker.pick(
        context,
        locations: locations,
        selectedLocationId: item.location?.id,
      );
      if (picked == null || picked.id == item.location?.id || !mounted) {
        return;
      }
      await ref
          .read(foodDetailControllerProvider(itemId).notifier)
          .updateItem(
            FoodItemUpdate(
              name: item.name,
              description: item.description,
              categoryId: item.category?.id,
              locationId: picked.id,
              unit: item.unit,
              lowStockThreshold: item.lowStockThreshold,
              barcode: item.barcode,
              notes: item.notes,
              icon: item.icon,
              imageURL: item.imageURL,
            ),
          );
      if (!mounted) return;
      final name = locations.where((l) => l.id == picked.id).firstOrNull?.name;
      showHToast(
        context,
        name == null ? l10n.foodUpdateSuccess : l10n.foodDetailMovedTo(name),
      );
    } catch (_) {
      if (mounted) _showSnackBar(context, l10n.foodUpdateError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showDeleteItemSheet(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_outline,
      title: l10n.foodDeleteItemTitle,
      description: l10n.foodDeleteItemDescription,
      destructiveLabel: l10n.delete,
      keepLabel: l10n.commonCancel,
      onConfirm: () =>
          ref.read(foodDetailControllerProvider(itemId).notifier).deleteItem(),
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

  /// The sheet adds the item to the chosen list and confirms it itself.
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

  void _showDeleteBatchSheet(BuildContext context, FoodItemBatchOut batch) {
    final l10n = AppLocalizations.of(context)!;
    ConfirmDeleteSheet.show(
      context,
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
    );
  }

  static void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

enum _ItemAction { history, delete }

/// [HActions] in rows that fit: as many per row as the widest single word
/// of the labels allows (four on a phone; fewer as the text grows), so a
/// label wraps between words but never inside one. [busy] dims and locks
/// them while a quick action runs.
class _ActionRows extends StatelessWidget {
  const _ActionRows({required this.actions, required this.busy});

  final List<HAction> actions;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final style = hText(context, 13, weight: FontWeight.w700);
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    var widest = 54.0; // the round icon
    for (final action in actions) {
      for (final word in action.label.split(RegExp(r'\s+'))) {
        final painter = TextPainter(
          text: TextSpan(text: word, style: style),
          textDirection: direction,
          textScaler: scaler,
          maxLines: 1,
        )..layout();
        widest = math.max(widest, painter.width);
        painter.dispose();
      }
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        // HActions puts 6 px between its Expanded slots.
        final fit = ((constraints.maxWidth + 6) / (widest + 6)).floor();
        final perRow = math.max(1, math.min(fit, actions.length));
        return IgnorePointer(
          ignoring: busy,
          child: AnimatedOpacity(
            opacity: busy ? 0.45 : 1,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 150),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < actions.length; i += perRow)
                  HActions(
                    actions: actions.sublist(
                      i,
                      math.min(i + perRow, actions.length),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Design `HeroBox(hue 135)`: the product photo, else the item's emoji, else
/// the pantry glyph.
class _FoodHero extends StatelessWidget {
  const _FoodHero({required this.item});

  final FoodItemOut item;

  @override
  Widget build(BuildContext context) {
    final image = item.imageURL.trim();
    final emoji = item.icon.trim();
    final glyph = emoji.isEmpty
        ? null
        : Center(child: Text(emoji, style: const TextStyle(fontSize: 84)));
    return Semantics(
      container: true,
      image: true,
      label: item.name,
      excludeSemantics: true,
      child: HeroBox(
        hue: HoomiModule.food.hue,
        icon: HoomiModule.food.glyph,
        height: 190,
        child: image.isEmpty
            ? glyph
            : Image.network(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    glyph ??
                    Center(
                      child: Icon(
                        HoomiModule.food.glyph,
                        size: 80,
                        color: context.glass.modTone(HoomiModule.food.hue).fg,
                      ),
                    ),
              ),
      ),
    );
  }
}

/// Details facts (`Facts`, `hoomi-details1.jsx:157`) plus the category,
/// price, description and notes the old overview card showed.
class _DetailsFacts extends StatelessWidget {
  const _DetailsFacts({
    required this.item,
    required this.unitName,
    required this.days,
  });

  final FoodItemOut item;
  final String unitName;
  final int? days;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final g = context.glass;
    final bought = item.batches
        .map((batch) => batch.purchaseDate)
        .whereType<DateTime>()
        .fold<DateTime?>(
          null,
          (latest, date) =>
              latest == null || date.isAfter(latest) ? date : latest,
        );
    final notes = [
      item.description.trim(),
      item.notes.trim(),
    ].where((text) => text.isNotEmpty).toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FactsLayout(
          facts: [
            HFact(
              label: l10n.foodDetailBestBefore,
              value: days == null ? l10n.foodNoExpiry : _whenLabel(l10n, days!),
              icon: Icons.event_rounded,
            ),
            HFact(
              label: l10n.foodDetailKeptIn,
              value: item.location?.name ?? l10n.foodDetailNoLocation,
              icon: Icons.kitchen_rounded,
            ),
            HFact(
              label: l10n.foodDetailBought,
              value: bought == null
                  ? null
                  : DateFormat.yMMMd(locale).format(bought),
              icon: Icons.shopping_bag_rounded,
            ),
            HFact(
              label: l10n.foodDetailRunningLowAt,
              value: item.lowStockThreshold > 0
                  ? formatPantryQuantityWithUnit(
                      context,
                      item.lowStockThreshold,
                      unitName,
                    )
                  : null,
              icon: Icons.notifications_rounded,
            ),
            HFact(
              label: l10n.category,
              value: item.category?.name ?? l10n.foodCategoryNone,
              icon: Icons.category_rounded,
            ),
            HFact(
              label: l10n.price,
              value: item.price == null
                  ? null
                  : NumberFormat.simpleCurrency(
                      locale: locale,
                    ).format(item.price),
              icon: Icons.sell_rounded,
            ),
          ],
        ),
        if (notes.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: GlassCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final (i, text) in notes.indexed) ...[
                    if (i > 0) const SizedBox(height: 8),
                    Text(
                      text,
                      style: hText(
                        context,
                        15,
                        color: i == 0 ? g.ink : g.inkSoft,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// [HFacts] tiles, or one full-width row per fact when two columns would
/// squeeze the labels (narrow phones, large text).
class _FactsLayout extends StatelessWidget {
  const _FactsLayout({required this.facts});

  final List<HFact> facts;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(
      builder: (context, constraints) {
        if ((constraints.maxWidth - 10) / 2 >= 120 * scale) {
          return HFacts(facts: facts);
        }
        final g = context.glass;
        return GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(
            children: [
              for (final (i, fact) in facts.indexed)
                HRow(
                  divider: i > 0,
                  leading: Icon(fact.icon, color: g.inkSoft),
                  title: Text(fact.label),
                  subtitle: Text(
                    fact.value == null || fact.value!.isEmpty
                        ? '—'
                        : fact.value!,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Best-before wording (`hdays`, `hoomi-details1.jsx:132`): Expired /
/// Today / Tomorrow / In N days (≤ 14) / In N weeks (< 60) / In N months.
String _whenLabel(AppLocalizations l10n, int days) {
  if (days <= 1) return expiryLabel(days, l10n);
  if (days <= 14) return l10n.foodDetailInDays(days);
  if (days < 60) return l10n.foodDetailInWeeks((days / 7).round());
  return l10n.foodDetailInMonths((days / 30).round());
}

/// Packs = the item's batches, each with Edit / Delete, plus "Add batch".
class _Packs extends StatelessWidget {
  const _Packs({
    required this.batches,
    required this.unitName,
    required this.onAdd,
    required this.onManage,
    required this.onEdit,
    required this.onDelete,
  });

  final List<FoodItemBatchOut> batches;
  final String unitName;
  final VoidCallback onAdd;

  /// Opens the full batches screen (search, filters, table).
  final VoidCallback onManage;
  final void Function(FoodItemBatchOut batch) onEdit;
  final void Function(FoodItemBatchOut batch) onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final add = HButton.tonal(
      full: true,
      icon: Icons.add_rounded,
      label: l10n.foodDetailAddBatch,
      onPressed: onAdd,
    );
    if (batches.isEmpty) {
      final g = context.glass;
      return GlassCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.inventory_2_rounded, color: g.inkSoft),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.foodDetailNoBatches,
                    style: hText(context, 15, color: g.inkSoft),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            add,
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final batch in batches) ...[
          FoodBatchRow(
            batch: batch,
            unitName: unitName,
            onEdit: () => onEdit(batch),
            onDelete: () => onDelete(batch),
          ),
          const SizedBox(height: 10),
        ],
        add,
        const SizedBox(height: 8),
        HButton.glass(
          full: true,
          icon: Icons.tune_rounded,
          label: l10n.foodDetailManageBatches,
          onPressed: onManage,
        ),
      ],
    );
  }
}

/// "Cook it" (`hoomi-details1.jsx:166`): recipes linking this food; hidden
/// when there are none.
class _CookIt extends ConsumerWidget {
  const _CookIt({required this.item});

  final FoodItemOut item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipes =
        ref
            .watch(foodRecipeMatchesProvider((id: item.id, name: item.name)))
            .valueOrNull ??
        const <RecipeOut>[];
    if (recipes.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.foodDetailCookIt),
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(
            children: [
              for (final (i, recipe) in recipes.indexed)
                HRow(
                  divider: i > 0,
                  onTap: () =>
                      context.push(Routes.recipesDetail_(id: recipe.id)),
                  leading: ModIcon.module(HoomiModule.recipes, size: 40),
                  title: Text(recipe.name),
                  subtitle: Text(
                    '${l10n.recipeMinutesShort(recipe.prepTime + recipe.cookTime)}'
                    ' · '
                    '${recipe.readiness.missingCount > 0 ? l10n.recipeMissingLabel(recipe.readiness.missingCount) : l10n.recipeReadinessReady}',
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: g.inkMuted,
                  ),
                ),
            ],
          ),
        ),
      ],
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

/// "How much is left" (`hoomi-details1.jsx:150`): the stock figure, low
/// stock / batch chips and the consume + add-stock steppers (consume takes
/// from the oldest-expiring batch on the server; add stock opens the batch
/// form with the amount).
class _StockActionsCard extends StatelessWidget {
  const _StockActionsCard({
    required this.item,
    required this.state,
    required this.amount,
    required this.unitName,
    required this.canAddToShoppingList,
    required this.onConsume,
    required this.onAddBatch,
    required this.onAddToShoppingList,
  });

  final FoodItemOut item;
  final FoodDetailState state;
  final String amount;
  final String unitName;
  final bool canAddToShoppingList;
  final Future<bool> Function(num quantity) onConsume;
  final Future<bool> Function(num quantity) onAddBatch;
  final VoidCallback onAddToShoppingList;

  bool get _lowStock =>
      item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;

  bool get _needsRestock {
    // On the expiry day it already needs restocking (calendar days, not
    // instants, so DST and UTC-midnight values cannot shift it).
    final expired =
        item.expiryDate != null &&
        daysUntilExpiry(item.expiryDate!, DateTime.now()) <= 0;
    return _lowStock || expired;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            container: true,
            label: '${l10n.foodDetailTotalStock}: $amount',
            excludeSemantics: true,
            child: AnimatedSwitcher(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 220),
              child: Column(
                key: ValueKey<num>(item.quantity),
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      formatPantryQuantity(context, item.quantity),
                      style: hText(
                        context,
                        30,
                        weight: FontWeight.w800,
                        color: _lowStock
                            ? _semanticTone(context, colors.warning)
                            : g.ink,
                      ),
                    ),
                  ),
                  Text(
                    unitName,
                    textAlign: TextAlign.center,
                    style: hText(context, 14, color: g.inkSoft),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              if (_lowStock)
                _StatusChip(
                  icon: Icons.warning_amber_rounded,
                  label: l10n.foodDetailLowStock,
                  color: colors.warning,
                ),
              _NeutralStatusChip(
                icon: Icons.layers_outlined,
                label: l10n.foodDetailTotalBatches(item.batches.length),
              ),
            ],
          ),
          if (item.lowStockThreshold > 0) ...[
            const SizedBox(height: 8),
            Text(
              l10n.foodDetailStockThreshold(item.lowStockThreshold, unitName),
              textAlign: TextAlign.center,
              style: hText(context, 13, color: g.inkSoft),
            ),
          ],
          const SizedBox(height: 14),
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
            HButton.tonal(
              full: true,
              icon: Icons.add_shopping_cart_rounded,
              label: l10n.pantryAddToShoppingListAction,
              onPressed: onAddToShoppingList,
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
