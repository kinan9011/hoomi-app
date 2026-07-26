import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../food/data/food_repository.dart';
import '../../food/ui/food_barcode_scan_screen.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_store_picker.dart';
import 'widgets/shopping_trip_item_row.dart';

class TripItem {
  const TripItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.checked,
    required this.aisleOrder,
  });

  final String id;
  final String name;
  final int quantity;
  final String unit;
  final bool checked;
  final int aisleOrder;
}

class TripGroup {
  const TripGroup({
    required this.aisleName,
    required this.aisleOrder,
    required this.items,
  });

  final String aisleName;
  final int aisleOrder;
  final List<TripItem> items;
}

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
  static const double _compactBreakpoint = 600;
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
    _activeStoreId = widget.storeId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _loadInitialStore();
      }
    });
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
    if (_updatingItemIds.isNotEmpty || _barcodeActionInProgress) return;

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
    if (_barcodeActionInProgress ||
        _updatingItemIds.isNotEmpty ||
        _activeStoreId == null) {
      return;
    }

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

  bool _isDetailReady(ShoppingDetailState state) {
    return state.status != ShoppingDetailStatus.initial &&
        state.status != ShoppingDetailStatus.loading &&
        state.status != ShoppingDetailStatus.failure &&
        state.status != ShoppingDetailStatus.notFound;
  }

  String _formatMinorUnits(BuildContext context, int value) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    return NumberFormat.currency(
      locale: locale,
      symbol: '',
      decimalDigits: 2,
    ).format(value / 100).trim();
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

    return RefreshIndicator(
      onRefresh: _refreshTrip,
      child: CustomScrollView(
        primary: false,
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          for (final group in groups) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiSpacing.md,
                  HoomiSpacing.lg,
                  HoomiSpacing.md,
                  HoomiSpacing.sm,
                ),
                child: Row(
                  children: [
                    Expanded(child: SectionHeader(label: group.aisleName)),
                    const SizedBox(width: HoomiSpacing.sm),
                    Flexible(
                      child: Text(
                        l10n.shoppingTripAisleItems(group.items.length),
                        textAlign: TextAlign.end,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: HoomiSpacing.sm,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (index.isOdd) {
                    return Divider(
                      height: 1,
                      indent: HoomiSpacing.xl,
                      endIndent: HoomiSpacing.md,
                      color: Theme.of(context).colorScheme.outlineVariant,
                    );
                  }

                  final item = group.items[index ~/ 2];
                  return ShoppingTripItemRow(
                    key: ValueKey(item.id),
                    name: item.name,
                    quantity: item.quantity,
                    unit: item.unit,
                    checked: item.checked,
                    enabled:
                        _updatingItemIds.isEmpty && !_barcodeActionInProgress,
                    isUpdating: _updatingItemIds.contains(item.id),
                    onToggle: () =>
                        _toggleItem(itemId: item.id, checked: item.checked),
                  );
                }, childCount: group.items.length * 2 - 1),
              ),
            ),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl)),
        ],
      ),
    );
  }

  Widget _buildHeader(
    ShoppingDetailState detailState,
    StoreOut? store,
    double availableWidth,
  ) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isCompact = availableWidth < _compactBreakpoint;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final listName = detailState.list?.name.trim();
    final effectiveListName = listName == null || listName.isEmpty
        ? l10n.shoppingTripDefaultListName
        : listName;
    final checkedCount = detailState.list?.checkedCount ?? 0;
    final itemCount = detailState.list?.itemCount ?? 0;

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.shoppingTripTitle,
          style:
              (isCompact
                      ? theme.textTheme.headlineMedium
                      : theme.textTheme.displaySmall)
                  ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Text(
          effectiveListName,
          maxLines: textScale >= 1.5 ? null : 2,
          overflow: textScale >= 1.5
              ? TextOverflow.visible
              : TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );

    final actions = Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (_activeStoreId != null)
          OutlinedButton.icon(
            onPressed: _changeStore,
            icon: const Icon(Icons.storefront_outlined),
            label: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: Text(
                store != null && textScale < 1.3
                    ? store.name
                    : l10n.shoppingTripChangeStore,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        TextButton.icon(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.check_rounded),
          label: Text(l10n.shoppingTripDone),
        ),
      ],
    );

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        isCompact ? HoomiSpacing.lg : HoomiSpacing.xl,
        isCompact ? HoomiSpacing.lg : HoomiSpacing.xl,
        isCompact ? HoomiSpacing.lg : HoomiSpacing.xl,
        HoomiSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (availableWidth < 520 || textScale >= 1.5) ...[
            titleBlock,
            const SizedBox(height: HoomiSpacing.md),
            actions,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: titleBlock),
                const SizedBox(width: HoomiSpacing.lg),
                Flexible(child: actions),
              ],
            ),
          if (_activeStoreId != null && itemCount > 0) ...[
            const SizedBox(height: HoomiSpacing.md),
            Semantics(
              excludeSemantics: true,
              label: l10n.shoppingHeaderCheckedCount(checkedCount, itemCount),
              child: availableWidth < 420 || textScale >= 1.5
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.shoppingHeaderCheckedCount(
                            checkedCount,
                            itemCount,
                          ),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusFull,
                          ),
                          child: LinearProgressIndicator(
                            value: (checkedCount / itemCount).clamp(0.0, 1.0),
                            minHeight: 8,
                            backgroundColor:
                                theme.colorScheme.surfaceContainerHighest,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusFull,
                            ),
                            child: LinearProgressIndicator(
                              value: (checkedCount / itemCount).clamp(0.0, 1.0),
                              minHeight: 8,
                              backgroundColor:
                                  theme.colorScheme.surfaceContainerHighest,
                            ),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Text(
                          l10n.shoppingHeaderCheckedCount(
                            checkedCount,
                            itemCount,
                          ),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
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
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final totalLabel = _formatMinorUnits(context, total);
    final budgetLabel = _formatMinorUnits(context, budget);

    final summary = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.shoppingTripTotalAmount(totalLabel),
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        if (progress != null) ...[
          const SizedBox(height: HoomiSpacing.xs),
          Semantics(
            excludeSemantics: true,
            label: l10n.shoppingTripBudgetProgress(totalLabel, budgetLabel),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                color: isOverBudget ? theme.colorScheme.error : null,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.shoppingTripBudgetProgress(totalLabel, budgetLabel),
            style: theme.textTheme.labelMedium?.copyWith(
              color: isOverBudget
                  ? theme.colorScheme.error
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );

    final scanButton = FilledButton.icon(
      onPressed: _barcodeActionInProgress || _updatingItemIds.isNotEmpty
          ? null
          : _scanBarcode,
      icon: _barcodeActionInProgress
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.qr_code_scanner_rounded),
      label: Text(
        _barcodeActionInProgress
            ? l10n.shoppingTripScanInProgress
            : l10n.shoppingTripScanBarcode,
      ),
    );

    return Material(
      color: theme.colorScheme.surface,
      surfaceTintColor: theme.colorScheme.surfaceTint,
      elevation: 3,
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
        appBar: widget.showAppBar ? _buildAppBar(context) : null,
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
                          child: _buildHeader(
                            detailState,
                            store,
                            constraints.maxWidth,
                          ),
                        ),
                      ),
                      Divider(
                        height: 1,
                        color: Theme.of(context).colorScheme.outlineVariant,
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

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(leading: const BackButton());
  }
}

class _ShoppingTripActionException implements Exception {
  const _ShoppingTripActionException();
}
