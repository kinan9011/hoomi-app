import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../food/data/food_repository.dart';
import '../../food/ui/food_barcode_scan_screen.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../data/shopping_stores_controller.dart';
import '../data/shopping_trip_groups.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_store_picker.dart';
import 'widgets/shopping_trip_item_row.dart';
import 'widgets/shopping_ui_helpers.dart';

class ShoppingTripScreen extends ConsumerStatefulWidget {
  const ShoppingTripScreen({
    super.key,
    required this.listId,
    this.storeId,
    required this.showAppBar,
  });

  final String listId;
  final String? storeId;
  final bool showAppBar;

  @override
  ConsumerState<ShoppingTripScreen> createState() => _ShoppingTripScreenState();
}

class _ShoppingTripScreenState extends ConsumerState<ShoppingTripScreen> {
  static const double _expandedBreakpoint = 840;
  static const double _maxContentWidth = 960;

  String? _activeStoreId;
  bool _storeSelectionInProgress = false;
  bool _barcodeActionInProgress = false;
  bool _refreshInProgress = false;
  String? _storeLoadErrorId;
  final Set<String> _updatingItemIds = <String>{};

  @override
  void initState() {
    super.initState();
    // Keep the screen on while shopping; the phone is held in one hand.
    unawaited(_setWakelock(true));
    _activeStoreId = widget.storeId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _loadInitialStore();
      }
    });
  }

  @override
  void dispose() {
    unawaited(_setWakelock(false));
    super.dispose();
  }

  /// Best effort: the plugin is missing on some platforms and in tests.
  static Future<void> _setWakelock(bool enable) async {
    try {
      await WakelockPlus.toggle(enable: enable);
    } catch (_) {}
  }

  @override
  void didUpdateWidget(covariant ShoppingTripScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final storeChanged = oldWidget.storeId != widget.storeId;
    final listChanged = oldWidget.listId != widget.listId;

    if (storeChanged) {
      _activeStoreId = widget.storeId;
      _storeLoadErrorId = null;
    }
    if (listChanged) {
      _updatingItemIds.clear();
    }
    if (storeChanged || listChanged) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _loadInitialStore();
        }
      });
    }
  }

  StoreOut? _activeStore(List<StoreOut> stores) {
    final activeStoreId = _activeStoreId;
    if (activeStoreId == null) return null;

    for (final store in stores) {
      if (store.id == activeStoreId) return store;
    }
    return null;
  }

  void _setTripStore(StoreOut store) {
    ref
        .read(shoppingDetailControllerProvider(widget.listId).notifier)
        .setTripStore(store);
  }

  Future<void> _loadInitialStore() async {
    final storeId = _activeStoreId;
    if (storeId == null || _storeSelectionInProgress) return;

    final existingStore = _activeStore(
      ref.read(shoppingStoresControllerProvider).stores,
    );
    if (existingStore != null) {
      _storeLoadErrorId = null;
      _setTripStore(existingStore);
      if (mounted) setState(() {});
      return;
    }

    await _loadStore(storeId);
  }

  Future<void> _loadStore(String storeId) async {
    if (_storeSelectionInProgress) return;

    setState(() {
      _storeSelectionInProgress = true;
      _storeLoadErrorId = null;
    });
    try {
      await ref
          .read(shoppingStoresControllerProvider.notifier)
          .loadStoreDetail(storeId);
      if (!mounted) return;

      final store = _activeStore(
        ref.read(shoppingStoresControllerProvider).stores,
      );
      if (store != null) {
        _storeLoadErrorId = null;
        _setTripStore(store);
      }
    } catch (_) {
      _storeLoadErrorId = storeId;
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.shoppingTripStoreLoadFailure)),
      );
    } finally {
      if (mounted) {
        setState(() => _storeSelectionInProgress = false);
      }
    }
  }

  Future<void> _selectStore(String storeId) async {
    if (_storeSelectionInProgress) return;
    setState(() => _activeStoreId = storeId);
    await _loadStore(storeId);
  }

  void _changeStore() {
    if (_storeSelectionInProgress ||
        _barcodeActionInProgress ||
        _updatingItemIds.isNotEmpty) {
      return;
    }
    setState(() {
      _activeStoreId = null;
      _storeLoadErrorId = null;
    });
  }

  Future<void> _toggleItem({
    required String itemId,
    required bool checked,
  }) async {
    // Toggles are optimistic, so different items can be checked off in quick
    // succession; only a second tap on the same in-flight item is ignored.
    if (_updatingItemIds.contains(itemId) || _barcodeActionInProgress) return;

    final listId = widget.listId;
    setState(() => _updatingItemIds.add(itemId));
    final newStatus = checked
        ? ShoppingItemStatus.pending
        : ShoppingItemStatus.checked;
    try {
      await ref
          .read(shoppingDetailControllerProvider(listId).notifier)
          .toggleItemChecked(itemId, newStatus);
      if (!mounted || widget.listId != listId) return;

      final state = ref.read(shoppingDetailControllerProvider(listId));
      if (state.itemMutationStatus == ShoppingMutationStatus.failure) {
        throw const _ShoppingTripActionException();
      }
    } catch (_) {
      if (!mounted || widget.listId != listId) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingTripToggleFailure)));
    } finally {
      if (mounted) {
        setState(() => _updatingItemIds.remove(itemId));
      }
    }
  }

  Future<void> _refreshTrip() async {
    if (_refreshInProgress) return;

    final listId = widget.listId;
    setState(() => _refreshInProgress = true);
    try {
      final futures = <Future<void>>[
        ref.read(shoppingDetailControllerProvider(listId).notifier).refresh(),
      ];
      final storeId = _activeStoreId;
      if (storeId != null) {
        futures.add(
          ref
              .read(shoppingStoresControllerProvider.notifier)
              .loadStoreDetail(storeId),
        );
      }
      await Future.wait(futures);
      if (!mounted || widget.listId != listId) return;

      final store = _activeStore(
        ref.read(shoppingStoresControllerProvider).stores,
      );
      if (store != null) {
        _setTripStore(store);
      }
    } catch (_) {
      if (!mounted || widget.listId != listId) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingTripRefreshFailure)));
    } finally {
      if (mounted) {
        setState(() => _refreshInProgress = false);
      }
    }
  }

  Future<void> _scanBarcode() async {
    if (_barcodeActionInProgress || _activeStoreId == null) return;

    final listId = widget.listId;
    final barcode = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const FoodBarcodeScanScreen()),
    );
    if (!mounted ||
        widget.listId != listId ||
        barcode == null ||
        _activeStoreId == null) {
      return;
    }

    setState(() => _barcodeActionInProgress = true);
    try {
      final result = await ref
          .read(foodRepositoryProvider)
          .lookupBarcode(barcode);
      await ref
          .read(shoppingDetailControllerProvider(listId).notifier)
          .addItem(
            ShoppingItemCreate(
              name: result.name,
              quantity: 1,
              unit: PantryUnit.piece.toJson(),
              storeIds: [_activeStoreId!],
            ),
          );
      if (!mounted || widget.listId != listId) return;

      final state = ref.read(shoppingDetailControllerProvider(listId));
      if (state.itemMutationStatus == ShoppingMutationStatus.failure) {
        throw const _ShoppingTripActionException();
      }
    } catch (_) {
      if (!mounted || widget.listId != listId) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingTripScanAddFailure)));
    } finally {
      if (mounted) {
        setState(() => _barcodeActionInProgress = false);
      }
    }
  }

  String _groupLabel(AppLocalizations l10n, TripGroup group) {
    return switch (group.kind) {
      TripGroupKind.aisle when group.aisleName.trim().isNotEmpty =>
        group.aisleName,
      TripGroupKind.aisle => l10n.shoppingAisleLabel(group.aislePosition!),
      TripGroupKind.other => l10n.shoppingTripOtherItems,
      TripGroupKind.notAtStore => l10n.shoppingTripNotAtStore,
    };
  }

  void _finishTrip() {
    if (context.canPop()) {
      context.pop();
    } else {
      // Opened from a deep link: there is no list screen underneath.
      context.go(Routes.shoppingListDetail_(id: widget.listId));
    }
  }

  bool _isDetailReady(ShoppingDetailState state) {
    return state.status != ShoppingDetailStatus.initial &&
        state.status != ShoppingDetailStatus.loading &&
        state.status != ShoppingDetailStatus.failure &&
        state.status != ShoppingDetailStatus.notFound;
  }

  Widget _buildContent(
    ShoppingDetailState detailState,
    ShoppingStoresState storesState,
  ) {
    final l10n = AppLocalizations.of(context)!;

    if (_activeStoreId == null) {
      return ShoppingStorePicker(
        onSelected: _selectStore,
        isSelecting: _storeSelectionInProgress,
      );
    }

    if (_storeSelectionInProgress) {
      return LoadingView(message: l10n.shoppingLoadingStore);
    }

    if (_storeLoadErrorId == _activeStoreId) {
      return ErrorView(
        message: l10n.shoppingTripStoreLoadFailure,
        onRetry: () {
          final storeId = _activeStoreId;
          if (storeId != null) {
            _loadStore(storeId);
          }
        },
        retryLabel: l10n.shoppingRetry,
      );
    }

    if (detailState.status == ShoppingDetailStatus.initial ||
        detailState.status == ShoppingDetailStatus.loading) {
      return LoadingView(message: l10n.shoppingLoadingTrip);
    }

    if (detailState.status == ShoppingDetailStatus.failure ||
        detailState.status == ShoppingDetailStatus.notFound) {
      return ErrorView(
        message: l10n.shoppingTripLoadFailure,
        onRetry: _refreshTrip,
        retryLabel: l10n.shoppingRetry,
      );
    }

    final store = _activeStore(storesState.stores);
    if (store == null) {
      if (storesState.status == ShoppingStoresStatus.initial ||
          storesState.status == ShoppingStoresStatus.loading) {
        return LoadingView(message: l10n.shoppingLoadingStore);
      }
      return ErrorView(
        message: l10n.shoppingTripStoreLoadFailure,
        onRetry: () {
          final storeId = _activeStoreId;
          if (storeId != null) {
            _loadStore(storeId);
          }
        },
        retryLabel: l10n.shoppingRetry,
      );
    }

    final groups = ref
        .read(shoppingDetailControllerProvider(widget.listId).notifier)
        .groups;
    if (groups.isEmpty) {
      return RefreshIndicator(
        onRefresh: _refreshTrip,
        child: CustomScrollView(
          primary: false,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: EmptyStateView(
                  icon: Icons.shopping_cart_outlined,
                  title: l10n.shoppingTripEmptyTitle,
                  subtitle: l10n.shoppingTripEmptySubtitle,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final g = context.glass;
    return RefreshIndicator(
      onRefresh: _refreshTrip,
      child: ListView(
        primary: false,
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 32),
        children: [
          for (final group in groups) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(child: SecTitle(title: _groupLabel(l10n, group))),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 4, 14),
                  child: Text(
                    l10n.shoppingTripAisleItems(group.items.length),
                    style: hText(
                      context,
                      13.5,
                      weight: FontWeight.w700,
                      color: g.inkSoft,
                    ),
                  ),
                ),
              ],
            ),
            GlassList(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 2, 12, 2),
              children: [
                for (final item in group.items)
                  ShoppingTripItemRow(
                    key: ValueKey(item.id),
                    name: item.name,
                    quantity: item.quantity,
                    unit: item.unit,
                    checked: item.checked,
                    enabled: !_barcodeActionInProgress,
                    isUpdating: _updatingItemIds.contains(item.id),
                    onToggle: () =>
                        _toggleItem(itemId: item.id, checked: item.checked),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader(ShoppingDetailState detailState, StoreOut? store) {
    final l10n = AppLocalizations.of(context)!;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final listName = detailState.list?.name.trim();
    final effectiveListName = listName == null || listName.isEmpty
        ? l10n.shoppingTripDefaultListName
        : listName;
    // Count from the items so optimistic toggles move the bar immediately;
    // the list's own counters only change after the server round trip.
    final itemCount = detailState.items.length;
    final checkedCount = detailState.items.where((item) => item.checked).length;
    final allChecked = itemCount > 0 && checkedCount == itemCount;
    final progress = itemCount == 0 ? 0.0 : checkedCount / itemCount;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BigTitle(
            title: l10n.shoppingTripTitle,
            subtitle: effectiveListName,
            module: HoomiModule.shopping,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (_activeStoreId != null)
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 260),
                  child: HButton.glass(
                    onPressed: _changeStore,
                    icon: Icons.storefront_outlined,
                    label: store != null && textScale < 1.3
                        ? store.name
                        : l10n.shoppingTripChangeStore,
                    tooltip: l10n.shoppingTripChangeStore,
                  ),
                ),
              if (allChecked)
                HButton(
                  onPressed: _finishTrip,
                  icon: Icons.check_rounded,
                  label: l10n.shoppingTripFinish,
                )
              else
                HButton.ghost(
                  onPressed: _finishTrip,
                  icon: Icons.check_rounded,
                  label: l10n.shoppingTripDone,
                ),
            ],
          ),
          if (_activeStoreId != null && itemCount > 0) ...[
            const SizedBox(height: 12),
            GlassCard(
              padding: const EdgeInsets.all(14),
              child: Semantics(
                excludeSemantics: true,
                label: l10n.shoppingHeaderCheckedCount(checkedCount, itemCount),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.shoppingHeaderCheckedCount(checkedCount, itemCount),
                      style: hText(context, 15, weight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    HBar(value: progress, hue: 25),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBottomBar(ShoppingDetailState state) {
    final total = state.items.fold<int>(0, (sum, item) {
      return sum +
          (item.actualPrice > 0 ? item.actualPrice : item.estimatedPrice);
    });
    final budget = state.list?.budget ?? 0;
    final progress = budget > 0
        ? (total / budget).clamp(0.0, 1.0).toDouble()
        : null;
    final isOverBudget = budget > 0 && total > budget;
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final currency = ref.watch(shoppingCurrencyProvider);
    final totalLabel = formatShoppingMinorAmount(
      context,
      total,
      currency: currency,
    );
    final budgetLabel = formatShoppingMinorAmount(
      context,
      budget,
      currency: currency,
    );

    final summary = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.shoppingTripTotalAmount(totalLabel),
          style: hText(context, 16, weight: FontWeight.w800),
        ),
        if (progress != null) ...[
          const SizedBox(height: HoomiSpacing.xs),
          Semantics(
            excludeSemantics: true,
            label: l10n.shoppingTripBudgetProgress(totalLabel, budgetLabel),
            // Over budget paints the danger colour (value > 1).
            child: HBar(
              value: isOverBudget ? total / budget : progress,
              hue: 25,
              height: 6,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.shoppingTripBudgetProgress(totalLabel, budgetLabel),
            style: hText(
              context,
              13,
              weight: FontWeight.w600,
              color: isOverBudget ? g.danger.fg : g.inkSoft,
            ),
          ),
        ],
      ],
    );

    final scanButton = HButton(
      onPressed: _barcodeActionInProgress ? null : _scanBarcode,
      icon: _barcodeActionInProgress
          ? Icons.hourglass_top_rounded
          : Icons.qr_code_scanner_rounded,
      label: _barcodeActionInProgress
          ? l10n.shoppingTripScanInProgress
          : l10n.shoppingTripScanBarcode,
    );

    return DecoratedBox(
      decoration: g
          .card(radius: 24)
          .copyWith(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.5,
          ),
          child: SingleChildScrollView(
            primary: false,
            physics: const ClampingScrollPhysics(),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final stack =
                        constraints.maxWidth < 460 ||
                        MediaQuery.textScalerOf(context).scale(1) >= 1.5;
                    return Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        HoomiSpacing.lg,
                        HoomiSpacing.md,
                        HoomiSpacing.lg,
                        HoomiSpacing.md,
                      ),
                      child: stack
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                summary,
                                const SizedBox(height: HoomiSpacing.md),
                                scanButton,
                              ],
                            )
                          : Row(
                              children: [
                                Expanded(child: summary),
                                const SizedBox(width: HoomiSpacing.lg),
                                scanButton,
                              ],
                            ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final detailState = ref.watch(
      shoppingDetailControllerProvider(widget.listId),
    );
    final storesState = ref.watch(shoppingStoresControllerProvider);

    ref.listen<ShoppingStoresState>(shoppingStoresControllerProvider, (
      _,
      next,
    ) {
      final store = _activeStore(next.stores);
      if (store != null) {
        _setTripStore(store);
      }
    });

    final store = _activeStore(storesState.stores);
    final transitionDuration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);
    final showBottomBar =
        _activeStoreId != null &&
        store != null &&
        !_storeSelectionInProgress &&
        _isDetailReady(detailState);

    return DisplayFeatureSubScreen(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: widget.showAppBar ? shellTopBar(context) : null,
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isExpanded = constraints.maxWidth >= _expandedBreakpoint;
              final maxWidth = isExpanded
                  ? _maxContentWidth
                  : constraints.maxWidth;

              return Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: Column(
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: constraints.maxHeight * 0.55,
                        ),
                        child: SingleChildScrollView(
                          primary: false,
                          physics: const ClampingScrollPhysics(),
                          child: _buildHeader(detailState, store),
                        ),
                      ),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: transitionDuration,
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          child: KeyedSubtree(
                            key: ValueKey<Object?>(
                              _activeStoreId ?? 'store-picker',
                            ),
                            child: _buildContent(detailState, storesState),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        bottomNavigationBar: showBottomBar
            ? _buildBottomBar(detailState)
            : null,
      ),
    );
  }
}

class _ShoppingTripActionException implements Exception {
  const _ShoppingTripActionException();
}
