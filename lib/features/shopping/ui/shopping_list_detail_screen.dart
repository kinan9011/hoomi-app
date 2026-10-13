import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../expenses/data/expense_quick_log.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_lists_controller.dart';
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_add_item_sheet.dart';
import 'widgets/shopping_budget_bar.dart';
import 'widgets/shopping_completion_summary.dart';
import 'widgets/shopping_detail_actions.dart';
import 'widgets/shopping_detail_banners.dart';
import 'widgets/shopping_detail_edit_list_sheet.dart';
import 'widgets/shopping_detail_filter_strip.dart';
import 'widgets/shopping_detail_header.dart';
import 'widgets/shopping_detail_inline_add.dart';
import 'widgets/shopping_detail_item_tile.dart';
import 'widgets/shopping_detail_share.dart';
import 'widgets/shopping_item_photo_sheet.dart';
import 'widgets/shopping_move_item_sheet.dart';
import 'widgets/shopping_new_items_sheet.dart';
import 'widgets/shopping_toggle_capture_dialog.dart';
import 'widgets/shopping_unchecked_items_sheet.dart';
import 'widgets/shopping_unlinked_items_sheet.dart';

/// Width from which the detail switches to the two-pane layout.
const double _expandedBreakpoint = 840;

class ShoppingListDetailScreen extends ConsumerStatefulWidget {
  const ShoppingListDetailScreen({
    super.key,
    required this.listId,
    required this.showAppBar,
  });

  final String listId;

  final bool showAppBar;

  @override
  ConsumerState<ShoppingListDetailScreen> createState() =>
      _ShoppingListDetailScreenState();
}

class _ShoppingListDetailScreenState
    extends ConsumerState<ShoppingListDetailScreen> {
  String? _categoryFilter;
  String? _storeFilter;
  ShoppingItemSort _sort = ShoppingItemSort.nameAsc;
  List<String>? _customOrderIds;
  bool _sortChanged = false;
  bool _customOrderChanged = false;
  ShoppingDetailAction? _runningAction;
  final Set<String> _pendingItemIds = <String>{};

  AutoDisposeStateNotifierProvider<
    ShoppingDetailController,
    ShoppingDetailState
  >
  get _provider => shoppingDetailControllerProvider(widget.listId);

  ShoppingDetailController get _controller => ref.read(_provider.notifier);

  String get _sortPreferenceKey => 'shopping_list_sort_${widget.listId}';

  String get _customOrderPreferenceKey =>
      'shopping_list_custom_order_${widget.listId}';

  bool get _hasFilters => _categoryFilter != null || _storeFilter != null;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  // ─── Preferences ─────────────────────────────────────────────────────────────

  Future<void> _loadPreferences() async {
    final preferences = ref.read(appPreferencesStoreProvider);
    ShoppingItemSort? loadedSort;
    List<String>? loadedOrder;

    try {
      loadedSort = ShoppingItemSort.fromKey(
        await preferences.getString(_sortPreferenceKey),
      );
    } catch (error) {
      _debugLog('Could not load shopping sort preference: $error');
    }

    try {
      final rawOrder = await preferences.getString(_customOrderPreferenceKey);
      if (rawOrder != null) {
        final decoded = jsonDecode(rawOrder);
        if (decoded is List) {
          loadedOrder = decoded.whereType<String>().toList(growable: false);
        }
      }
    } catch (error) {
      _debugLog('Could not load shopping custom order: $error');
    }

    if (!mounted) return;
    setState(() {
      if (!_sortChanged && loadedSort != null) _sort = loadedSort;
      if (!_customOrderChanged) _customOrderIds = loadedOrder;
    });
  }

  Future<void> _saveSortPreference(ShoppingItemSort sort) async {
    try {
      await ref
          .read(appPreferencesStoreProvider)
          .setString(_sortPreferenceKey, sort.key);
    } catch (error) {
      _debugLog('Could not save shopping sort preference: $error');
    }
  }

  Future<void> _saveCustomOrder() async {
    final order = _customOrderIds;
    if (order == null) return;
    try {
      await ref
          .read(appPreferencesStoreProvider)
          .setString(_customOrderPreferenceKey, jsonEncode(order));
    } catch (error) {
      _debugLog('Could not save shopping custom order: $error');
    }
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────────

  static void _debugLog(String message) {
    if (kDebugMode) debugPrint(message);
  }

  Future<T?> _showSheet<T>(Widget child) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => child,
    );
  }

  void _showSnackBar(String message, {SnackBarAction? action}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), action: action));
  }

  void _setItemPending(String id, bool pending) {
    setState(() {
      if (pending) {
        _pendingItemIds.add(id);
      } else {
        _pendingItemIds.remove(id);
      }
    });
  }

  /// Lists screens cache their own copy of every list; nudge them after a
  /// change that alters this list's status, name or existence.
  void _invalidateLists() => ref.invalidate(shoppingListsControllerProvider);

  Future<void> _refresh() => _controller.refresh();

  void _openAddItemSheet() =>
      _showSheet<void>(ShoppingAddItemSheet(listId: widget.listId));

  void _startTrip() =>
      context.push(Routes.shoppingListTrip_(id: widget.listId));

  // ─── List actions ────────────────────────────────────────────────────────────

  Future<void> _handleDetailAction(ShoppingDetailAction action) async {
    if (_runningAction != null) return;
    setState(() => _runningAction = action);
    try {
      switch (action) {
        case ShoppingDetailAction.complete:
          await _completeList();
        case ShoppingDetailAction.edit:
          await _editList();
        case ShoppingDetailAction.archive:
          await _archive();
        case ShoppingDetailAction.restore:
          await _restore();
        case ShoppingDetailAction.saveAsTemplate:
          await _saveAsTemplate();
        case ShoppingDetailAction.syncNewItems:
          await _openSyncNewItemsSheet();
        case ShoppingDetailAction.share:
          await _showShareSheet();
        case ShoppingDetailAction.delete:
          await _confirmDeleteList();
      }
    } finally {
      if (mounted) setState(() => _runningAction = null);
    }
  }

  /// Unchecked items → unlinked items → complete → summary → template sync.
  Future<void> _completeList() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = _controller;
    final detail = ref.read(_provider);
    final unchecked = [
      for (final item in detail.items)
        if (!item.checked) item.id,
    ];

    if (unchecked.isNotEmpty) {
      final choice = await _showSheet<UncheckedChoice>(
        ShoppingUncheckedItemsSheet(uncheckedCount: unchecked.length),
      );
      if (!mounted || choice == null) return;

      switch (choice) {
        case UncheckedChoice.checkAll:
          final ok = await controller.checkItems(unchecked);
          if (!mounted) return;
          if (!ok) {
            _showSnackBar(l10n.shoppingCheckAllFailure);
            return;
          }
        case UncheckedChoice.moveToNew:
          try {
            await controller.moveItemsToNewList(
              unchecked,
              l10n.shoppingContinuedListName(
                detail.list?.name ?? l10n.shoppingListsTitle,
              ),
            );
          } catch (_) {
            if (mounted) _showSnackBar(l10n.shoppingMoveToNewListFailure);
            return;
          }
          if (!mounted) return;
        case UncheckedChoice.ignore:
          break;
      }
    }

    final ShoppingListOut completed;
    try {
      final unlinked = await controller.loadUnlinkedItems();
      if (!mounted) return;

      CompleteListRequest? request;
      if (unlinked.isNotEmpty) {
        final actions = await _showSheet<List<CompleteItemAction>>(
          ShoppingUnlinkedItemsSheet(unlinkedItems: unlinked),
        );
        if (!mounted || actions == null) return;
        request = CompleteListRequest(itemActions: actions);
      }

      completed = await controller.completeList(request: request);
    } catch (_) {
      if (mounted) _showSnackBar(l10n.shoppingListCompleteFailure);
      return;
    }
    _invalidateLists();
    if (!mounted) return;

    // Navigating to the expense form is deferred until the remaining
    // completion sheets are closed, so they never open on top of it.
    var logExpense = false;
    final canLogExpense = ref
        .read(usableModulesProvider)
        .contains(HoomiModule.expenses.id);
    await _showSheet<void>(
      ShoppingCompletionSummary(
        list: completed,
        onLogExpense: canLogExpense
            ? () {
                logExpense = true;
                Navigator.of(context).pop();
              }
            : null,
      ),
    );
    if (!mounted) return;

    if (completed.sourceTemplateId != null) {
      try {
        final newItems = await controller.loadNewItems();
        if (mounted && newItems.isNotEmpty) {
          await _showSheet<void>(
            ShoppingNewItemsSheet(listId: widget.listId, newItems: newItems),
          );
        }
      } catch (_) {
        // Offering the template sync is a convenience; the list itself is
        // already completed, so a failure here is not worth an error.
      }
    }

    if (logExpense && mounted) {
      context.push(
        expenseCreateUri(
          amount: completed.actualTotal / 100,
          comment: completed.name,
        ),
      );
    }
  }

  Future<void> _editList() async {
    final list = ref.read(_provider).list;
    if (list == null) return;
    final l10n = AppLocalizations.of(context)!;
    final saved = await _showSheet<bool>(
      ShoppingDetailEditListSheet(list: list),
    );
    if (!mounted || saved != true) return;
    _invalidateLists();
    _showSnackBar(l10n.shoppingListUpdated);
  }

  Future<void> _archive() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await _controller.archive();
      _invalidateLists();
      if (!mounted) return;
      _showSnackBar(
        l10n.shoppingListArchived,
        action: SnackBarAction(label: l10n.shoppingUndo, onPressed: _restore),
      );
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListArchiveFailure);
    }
  }

  Future<void> _restore() async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      await _controller.unarchive();
      _invalidateLists();
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListRestored);
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListRestoreFailure);
    }
  }

  Future<void> _saveAsTemplate() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final template = await _controller.saveAsTemplate();
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListSaveTemplateSuccess(template.name));
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListSaveTemplateFailure);
    }
  }

  Future<void> _openSyncNewItemsSheet() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final newItems = await _controller.loadNewItems();
      if (!mounted) return;
      if (newItems.isEmpty) {
        _showSnackBar(l10n.shoppingListSyncNoNewItems);
        return;
      }
      await _showSheet<void>(
        ShoppingNewItemsSheet(listId: widget.listId, newItems: newItems),
      );
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListSyncFailure);
    }
  }

  Future<void> _showShareSheet() async {
    final format = await _showSheet<ShoppingShareFormat>(
      const ShoppingShareFormatSheet(),
    );
    if (!mounted || format == null) return;
    await _share(format);
  }

  Future<void> _share(ShoppingShareFormat format) async {
    final l10n = AppLocalizations.of(context)!;
    final detail = ref.read(_provider);
    final list = detail.list;
    if (list == null) return;
    final visibleItems = _filteredSorted(detail.items);

    try {
      if (format == ShoppingShareFormat.text) {
        await Share.share(
          shoppingListToText(list, visibleItems, l10n),
          subject: list.name,
        );
        return;
      }

      final isCsv = format == ShoppingShareFormat.csv;
      final filename = shoppingShareFileName(list.name, isCsv ? 'csv' : 'json');
      final body = isCsv
          ? shoppingListToCsv(visibleItems)
          : shoppingListToJson(list, visibleItems);
      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/$filename');
      await file.writeAsString(body);
      await Share.shareXFiles([
        XFile(
          file.path,
          mimeType: isCsv ? 'text/csv' : 'application/json',
          name: filename,
        ),
      ], subject: list.name);
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingShareFailure);
    }
  }

  Future<void> _confirmDeleteList() async {
    final l10n = AppLocalizations.of(context)!;
    final name = ref.read(_provider).list?.name ?? '';
    final colors = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shoppingListDeleteConfirmTitle(name)),
        content: Text(l10n.shoppingListDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.shoppingActionCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.shoppingActionDelete),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    final messenger = ScaffoldMessenger.of(context);
    final deleted = await _controller.deleteList();
    if (!mounted) return;
    if (!deleted) {
      _showSnackBar(l10n.shoppingListDeleteFailure);
      return;
    }
    _invalidateLists();
    messenger.showSnackBar(SnackBar(content: Text(l10n.shoppingListDeleted)));
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.shoppingRoot_);
    }
  }

  // ─── Item actions ────────────────────────────────────────────────────────────

  Future<void> _onToggleItem(ShoppingItemOut item) async {
    final controller = _controller;
    if (_pendingItemIds.contains(item.id) || controller.isItemBusy(item.id)) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    _setItemPending(item.id, true);
    final ok = await controller.toggleItemChecked(
      item.id,
      item.checked ? ShoppingItemStatus.pending : ShoppingItemStatus.checked,
    );
    if (!mounted) return;
    _setItemPending(item.id, false);
    if (!ok) _showSnackBar(l10n.shoppingItemToggleFailure);
  }

  /// Deletes right away (the row disappears optimistically) and offers Undo,
  /// which re-creates the item.
  Future<void> _deleteItem(ShoppingItemOut item) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = _controller;
    final deleted = await controller.removeItem(item.id);
    if (!mounted) return;
    if (!deleted) {
      _showSnackBar(l10n.shoppingItemDeleteFailure);
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    _showSnackBar(
      l10n.shoppingItemDeleted,
      action: SnackBarAction(
        label: l10n.shoppingUndo,
        onPressed: () async {
          // The controller only lives while this screen does.
          if (!mounted) return;
          final message = switch (await controller.restoreItem(item)) {
            ShoppingItemRestore.restored => null,
            ShoppingItemRestore.restoredWithoutPhoto =>
              l10n.shoppingItemRestoredWithoutPhoto,
            ShoppingItemRestore.failed => l10n.shoppingItemRestoreFailure,
          };
          if (message != null) {
            messenger.showSnackBar(SnackBar(content: Text(message)));
          }
        },
      ),
    );
  }

  Future<void> _handleItemAction(
    ShoppingItemOut item,
    ShoppingDetailItemAction action,
  ) async {
    switch (action) {
      case ShoppingDetailItemAction.edit:
        await _showSheet<void>(
          ShoppingAddItemSheet(listId: widget.listId, existingItem: item),
        );
      case ShoppingDetailItemAction.recordPrice:
        await showDialog<bool>(
          context: context,
          builder: (_) =>
              ShoppingToggleCaptureDialog(listId: widget.listId, item: item),
        );
      case ShoppingDetailItemAction.move:
        await _showSheet<void>(
          ShoppingMoveItemSheet(currentListId: widget.listId, itemId: item.id),
        );
      case ShoppingDetailItemAction.photo:
        await _showSheet<void>(
          ShoppingItemPhotoSheet(listId: widget.listId, item: item),
        );
      case ShoppingDetailItemAction.delete:
        await _deleteItem(item);
    }
  }

  // ─── Filtering / sorting ─────────────────────────────────────────────────────

  List<ShoppingItemOut> _filterItems(List<ShoppingItemOut> items) {
    return items
        .where((item) {
          if (_categoryFilter != null && item.category != _categoryFilter) {
            return false;
          }
          if (_storeFilter != null &&
              !item.stores.any((store) => store.id == _storeFilter)) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
  }

  /// Filtered items in display order. Outside custom order, items still to
  /// buy come first and checked ones sink to the bottom.
  List<ShoppingItemOut> _filteredSorted(List<ShoppingItemOut> items) {
    final filtered = _filterItems(items);
    if (_sort == ShoppingItemSort.custom) {
      final order = _effectiveCustomOrder(items);
      final orderMap = {
        for (var index = 0; index < order.length; index++) order[index]: index,
      };
      filtered.sort(
        (a, b) =>
            (orderMap[a.id] ?? 1 << 30).compareTo(orderMap[b.id] ?? 1 << 30),
      );
      return filtered;
    }

    int byName(ShoppingItemOut a, ShoppingItemOut b) {
      final name = a.name.toLowerCase().compareTo(b.name.toLowerCase());
      return name != 0 ? name : a.id.compareTo(b.id);
    }

    filtered.sort((a, b) {
      if (a.checked != b.checked) return a.checked ? 1 : -1;
      final primary = switch (_sort) {
        ShoppingItemSort.qtyAsc => a.quantity.compareTo(b.quantity),
        ShoppingItemSort.originAsc => a.origin.toLowerCase().compareTo(
          b.origin.toLowerCase(),
        ),
        _ => 0,
      };
      return primary != 0 ? primary : byName(a, b);
    });
    return filtered;
  }

  List<String> _effectiveCustomOrder(List<ShoppingItemOut> allItems) {
    final currentIds = allItems.map((item) => item.id).toList(growable: false);
    final currentSet = currentIds.toSet();
    final saved = _customOrderIds ?? const <String>[];
    final savedSet = saved.toSet();
    return [
      ...saved.where(currentSet.contains),
      ...currentIds.where((id) => !savedSet.contains(id)),
    ];
  }

  void _reorderVisibleItems(
    int oldIndex,
    int newIndex,
    List<ShoppingItemOut> visibleItems,
    List<ShoppingItemOut> allItems,
  ) {
    final reorderedVisible = visibleItems.map((item) => item.id).toList();
    if (oldIndex < newIndex) newIndex -= 1;
    final movedId = reorderedVisible.removeAt(oldIndex);
    reorderedVisible.insert(newIndex, movedId);

    // Hidden (filtered-out) items keep their slots; visible ones are
    // re-dealt into the visible slots in their new order.
    final visibleSet = reorderedVisible.toSet();
    final visibleIterator = reorderedVisible.iterator;
    var hasNextVisible = visibleIterator.moveNext();
    final fullOrder = <String>[];
    for (final id in _effectiveCustomOrder(allItems)) {
      if (!visibleSet.contains(id)) {
        fullOrder.add(id);
      } else if (hasNextVisible) {
        fullOrder.add(visibleIterator.current);
        hasNextVisible = visibleIterator.moveNext();
      }
    }

    setState(() {
      _customOrderIds = fullOrder;
      _customOrderChanged = true;
    });
    unawaited(_saveCustomOrder());
  }

  void _onSort(ShoppingItemSort sort) {
    setState(() {
      _sort = sort;
      _sortChanged = true;
    });
    unawaited(_saveSortPreference(sort));
  }

  void _clearFilters() {
    setState(() {
      _categoryFilter = null;
      _storeFilter = null;
    });
  }

  // ─── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(_provider);
    final stores = ref.watch(shoppingStoresControllerProvider).stores;
    final list = state.list;
    final compact = MediaQuery.sizeOf(context).width < _expandedBreakpoint;
    final isActive = list?.status == ShoppingListStatus.active;
    final appBar = widget.showAppBar
        ? _buildAppBar(context, state, compact: compact)
        : null;

    if (list == null) {
      final Widget body = switch (state.status) {
        ShoppingDetailStatus.notFound => ErrorView(
          message: l10n.shoppingListNotFound,
        ),
        ShoppingDetailStatus.failure => ErrorView(
          message: l10n.shoppingLoadFailure,
          onRetry: _controller.retry,
          retryLabel: l10n.shoppingRetry,
        ),
        _ => LoadingView(message: l10n.shoppingLoadingList),
      };
      return Scaffold(
        appBar: appBar,
        body: SafeArea(
          // Pull-to-refresh works from the error states too.
          child: RefreshIndicator(
            onRefresh: _controller.retry,
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(child: body),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final visibleItems = _filteredSorted(state.items);
    final categories =
        state.items
            .map((item) => item.category)
            .where((category) => category.isNotEmpty)
            .toSet()
            .toList()
          ..sort();

    return Scaffold(
      appBar: appBar,
      floatingActionButton: isActive && compact
          ? FloatingActionButton.extended(
              tooltip: l10n.shoppingAddItemTooltip,
              onPressed: _openAddItemSheet,
              icon: const Icon(Icons.add),
              label: Text(l10n.shoppingAddItem),
            )
          : null,
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: compact
              ? HoomiOneUiResponsiveContent(
                  maxWidth: 820,
                  child: _buildCompactLayout(
                    state: state,
                    list: list,
                    visibleItems: visibleItems,
                    stores: stores,
                    categories: categories,
                  ),
                )
              : HoomiOneUiResponsiveContent(
                  maxWidth: 1440,
                  child: _buildExpandedLayout(
                    state: state,
                    list: list,
                    visibleItems: visibleItems,
                    stores: stores,
                    categories: categories,
                  ),
                ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    ShoppingDetailState state, {
    required bool compact,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final list = state.list;
    final canStartTrip =
        list?.status == ShoppingListStatus.active && state.items.isNotEmpty;
    return AppBar(
      leading: shellLeading(context),
      title: Text(
        list?.name ?? l10n.shoppingListsTitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      actions: [
        if (compact && canStartTrip)
          IconButton(
            icon: const Icon(Icons.directions_walk_outlined),
            tooltip: l10n.shoppingStartTripTooltip,
            onPressed: _runningAction == null ? _startTrip : null,
          ),
        if (compact && list != null)
          ShoppingDetailActionsMenu(
            actions: shoppingDetailActionsFor(list),
            enabled: _runningAction == null,
            onSelected: _handleDetailAction,
          ),
      ],
      bottom: _runningAction == null
          ? null
          : const PreferredSize(
              preferredSize: Size.fromHeight(2),
              child: LinearProgressIndicator(minHeight: 2),
            ),
    );
  }

  Widget _buildCompactLayout({
    required ShoppingDetailState state,
    required ShoppingListOut list,
    required List<ShoppingItemOut> visibleItems,
    required List<StoreOut> stores,
    required List<String> categories,
  }) {
    final isActive = list.status == ShoppingListStatus.active;
    return RefreshIndicator(
      onRefresh: _refresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: ShoppingDetailHeader(
              list: list,
              isSseConnected: state.isSseConnected,
              connectedUsers: state.connectedUsers,
            ),
          ),
          if (state.error != null)
            SliverToBoxAdapter(
              child: ShoppingDetailStaleDataBanner(onRetry: _refresh),
            ),
          SliverToBoxAdapter(child: ShoppingBudgetBar(list: list)),
          if (isActive) ...[
            const SliverToBoxAdapter(child: ShoppingDetailSeasonalBanner()),
            if (state.items.isNotEmpty)
              SliverToBoxAdapter(
                child: ShoppingDetailShopAtStoreButtons(
                  listId: widget.listId,
                  stores: stores,
                ),
              ),
          ],
          if (state.items.isNotEmpty)
            SliverToBoxAdapter(
              child: _buildFilterStrip(stores: stores, categories: categories),
            ),
          if (isActive)
            SliverToBoxAdapter(
              child: ShoppingDetailInlineAdd(listId: widget.listId),
            ),
          ..._buildItemSlivers(
            list: list,
            visibleItems: visibleItems,
            allItems: state.items,
          ),
          // Keeps the last row clear of the extended FAB.
          const SliverToBoxAdapter(child: SizedBox(height: 104)),
        ],
      ),
    );
  }

  Widget _buildExpandedLayout({
    required ShoppingDetailState state,
    required ShoppingListOut list,
    required List<ShoppingItemOut> visibleItems,
    required List<StoreOut> stores,
    required List<String> categories,
  }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isActive = list.status == ShoppingListStatus.active;

    return Padding(
      padding: const EdgeInsetsDirectional.all(HoomiSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 340,
            child: _ShoppingDetailOverviewPane(
              state: state,
              list: list,
              stores: stores,
              runningAction: _runningAction,
              onAction: _handleDetailAction,
              onStartTrip: _startTrip,
              onRetry: _refresh,
            ),
          ),
          const SizedBox(width: HoomiSpacing.lg),
          Expanded(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                border: Border.all(color: theme.colorScheme.outlineVariant),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                child: RefreshIndicator(
                  onRefresh: _refresh,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            HoomiSpacing.md,
                            HoomiSpacing.md,
                            HoomiSpacing.md,
                            HoomiSpacing.xs,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.shoppingListItemsTitle,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              if (isActive)
                                FilledButton.icon(
                                  onPressed: _openAddItemSheet,
                                  icon: const Icon(Icons.add),
                                  label: Text(l10n.shoppingAddItem),
                                ),
                            ],
                          ),
                        ),
                      ),
                      if (state.items.isNotEmpty)
                        SliverToBoxAdapter(
                          child: _buildFilterStrip(
                            stores: stores,
                            categories: categories,
                          ),
                        ),
                      if (isActive)
                        SliverToBoxAdapter(
                          child: ShoppingDetailInlineAdd(listId: widget.listId),
                        ),
                      const SliverToBoxAdapter(child: Divider(height: 1)),
                      ..._buildItemSlivers(
                        list: list,
                        visibleItems: visibleItems,
                        allItems: state.items,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterStrip({
    required List<StoreOut> stores,
    required List<String> categories,
  }) {
    return ShoppingDetailFilterStrip(
      category: _categoryFilter,
      store: _storeFilter,
      sort: _sort,
      stores: stores,
      categories: categories,
      onCategory: (value) => setState(() => _categoryFilter = value),
      onStore: (value) => setState(() => _storeFilter = value),
      onSort: _onSort,
      onClear: _hasFilters ? _clearFilters : null,
    );
  }

  List<Widget> _buildItemSlivers({
    required ShoppingListOut list,
    required List<ShoppingItemOut> visibleItems,
    required List<ShoppingItemOut> allItems,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final editable = list.status == ShoppingListStatus.active;

    if (visibleItems.isEmpty) {
      final filteredOut = allItems.isNotEmpty;
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: EmptyStateView(
              icon: filteredOut
                  ? Icons.filter_alt_off_outlined
                  : Icons.shopping_cart_outlined,
              title: filteredOut
                  ? l10n.shoppingNoItemsMatchFilters
                  : l10n.shoppingListEmpty,
              subtitle: filteredOut
                  ? l10n.shoppingNoItemsMatchFiltersSubtitle
                  : l10n.shoppingListEmptySubtitle,
              action: filteredOut
                  ? OutlinedButton.icon(
                      onPressed: _clearFilters,
                      icon: const Icon(Icons.filter_alt_off),
                      label: Text(l10n.shoppingClearFilters),
                    )
                  : editable
                  ? FilledButton.icon(
                      onPressed: _openAddItemSheet,
                      icon: const Icon(Icons.add),
                      label: Text(l10n.shoppingAddItem),
                    )
                  : null,
            ),
          ),
        ),
      ];
    }

    Widget tile(int index, {required bool reorderable}) {
      final item = visibleItems[index];
      return ShoppingDetailItemTile(
        key: ValueKey(item.id),
        item: item,
        index: index,
        reorderable: reorderable,
        editable: editable,
        pending: _pendingItemIds.contains(item.id),
        onToggle: () => _onToggleItem(item),
        onAction: (action) => _handleItemAction(item, action),
      );
    }

    const padding = EdgeInsetsDirectional.fromSTEB(
      HoomiSpacing.xs,
      HoomiSpacing.xs,
      HoomiSpacing.xs,
      HoomiSpacing.md,
    );

    if (_sort == ShoppingItemSort.custom && editable) {
      return [
        SliverPadding(
          padding: padding,
          sliver: SliverReorderableList(
            itemCount: visibleItems.length,
            onReorder: (oldIndex, newIndex) => _reorderVisibleItems(
              oldIndex,
              newIndex,
              visibleItems,
              allItems,
            ),
            itemBuilder: (context, index) => tile(index, reorderable: true),
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: padding,
        sliver: SliverList.separated(
          itemCount: visibleItems.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) => tile(index, reorderable: false),
        ),
      ),
    ];
  }
}

/// Left column of the wide layout: summary, budget, trip shortcuts and the
/// list actions as full-width buttons.
class _ShoppingDetailOverviewPane extends StatelessWidget {
  const _ShoppingDetailOverviewPane({
    required this.state,
    required this.list,
    required this.stores,
    required this.runningAction,
    required this.onAction,
    required this.onStartTrip,
    required this.onRetry,
  });

  final ShoppingDetailState state;
  final ShoppingListOut list;
  final List<StoreOut> stores;
  final ShoppingDetailAction? runningAction;
  final ValueChanged<ShoppingDetailAction> onAction;
  final VoidCallback onStartTrip;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isActive = list.status == ShoppingListStatus.active;
    final canStartTrip = isActive && state.items.isNotEmpty;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: ListView(
        padding: const EdgeInsetsDirectional.symmetric(
          vertical: HoomiSpacing.sm,
        ),
        children: [
          ShoppingDetailHeader(
            list: list,
            isSseConnected: state.isSseConnected,
            connectedUsers: state.connectedUsers,
          ),
          if (state.error != null)
            ShoppingDetailStaleDataBanner(onRetry: onRetry),
          ShoppingBudgetBar(list: list),
          if (isActive) const ShoppingDetailSeasonalBanner(),
          if (canStartTrip)
            ShoppingDetailShopAtStoreButtons(listId: list.id, stores: stores),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.md,
              HoomiSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (canStartTrip) ...[
                  FilledButton.icon(
                    onPressed: runningAction == null ? onStartTrip : null,
                    icon: const Icon(Icons.directions_walk_outlined),
                    label: Text(l10n.shoppingStartTripTooltip),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                ],
                for (final action in shoppingDetailActionsFor(list)) ...[
                  ShoppingDetailActionButton(
                    action: action,
                    busy: runningAction == action,
                    enabled: runningAction == null,
                    onPressed: () => onAction(action),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
