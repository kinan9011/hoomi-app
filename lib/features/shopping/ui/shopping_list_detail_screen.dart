import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/pantry/pantry_enums.dart';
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
import '../data/shopping_analytics_controller.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_lists_controller.dart';
import '../data/shopping_repository.dart';
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_add_item_sheet.dart';
import 'widgets/shopping_budget_bar.dart';
import 'widgets/shopping_completion_summary.dart';
import 'widgets/shopping_item_photo_sheet.dart';
import 'widgets/shopping_move_item_sheet.dart';
import 'widgets/shopping_new_items_sheet.dart';
import 'widgets/shopping_sse_indicator.dart';
import 'widgets/shopping_toggle_capture_dialog.dart';
import 'widgets/shopping_ui_helpers.dart';
import 'widgets/shopping_unchecked_items_sheet.dart';
import 'widgets/shopping_unlinked_items_sheet.dart';

enum _DetailAction {
  complete,
  archive,
  saveAsTemplate,
  syncNewItems,
  share,
  delete,
}

enum _ItemAction { edit, move, photo, delete }

enum _ShareFormat { text, csv, json }

enum ItemSort { nameAsc, qtyAsc, originAsc, custom }

extension _ItemSortCodec on ItemSort {
  String get key => switch (this) {
    ItemSort.nameAsc => 'name_asc',
    ItemSort.qtyAsc => 'qty_asc',
    ItemSort.originAsc => 'origin_asc',
    ItemSort.custom => 'custom',
  };

  static ItemSort fromKey(String? key) => switch (key) {
    'name_asc' => ItemSort.nameAsc,
    'qty_asc' => ItemSort.qtyAsc,
    'origin_asc' => ItemSort.originAsc,
    'custom' => ItemSort.custom,
    _ => ItemSort.nameAsc,
  };
}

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
  ItemSort _sort = ItemSort.nameAsc;
  List<String>? _customOrderIds;
  bool _sortChanged = false;
  bool _customOrderChanged = false;
  _DetailAction? _runningAction;
  final Set<String> _pendingItemIds = <String>{};

  String get _sortPreferenceKey => 'shopping_list_sort_${widget.listId}';

  String get _customOrderPreferenceKey =>
      'shopping_list_custom_order_${widget.listId}';

  bool get _hasFilters => _categoryFilter != null || _storeFilter != null;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final preferences = ref.read(appPreferencesStoreProvider);
    ItemSort? loadedSort;
    List<String>? loadedOrder;

    try {
      loadedSort = _ItemSortCodec.fromKey(
        await preferences.getString(_sortPreferenceKey),
      );
    } catch (error) {
      assert(() {
        debugPrint('Could not load shopping sort preference: $error');
        return true;
      }());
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
      assert(() {
        debugPrint('Could not load shopping custom order: $error');
        return true;
      }());
    }

    if (!mounted) return;
    setState(() {
      if (!_sortChanged && loadedSort != null) _sort = loadedSort;
      if (!_customOrderChanged) _customOrderIds = loadedOrder;
    });
  }

  Future<void> _saveSortPreference(ItemSort sort) async {
    try {
      await ref
          .read(appPreferencesStoreProvider)
          .setString(_sortPreferenceKey, sort.key);
    } catch (error) {
      assert(() {
        debugPrint('Could not save shopping sort preference: $error');
        return true;
      }());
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
      assert(() {
        debugPrint('Could not save shopping custom order: $error');
        return true;
      }());
    }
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

  Future<void> _runDetailAction(
    _DetailAction action,
    Future<void> Function() callback,
  ) async {
    if (_runningAction != null) return;
    setState(() => _runningAction = action);
    try {
      await callback();
    } finally {
      if (mounted) setState(() => _runningAction = null);
    }
  }

  Future<void> _completeWithUnlinkedSheet() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final provider = shoppingDetailControllerProvider(widget.listId);
      final detailState = ref.read(provider);
      final detailController = ref.read(provider.notifier);
      final unchecked = detailState.items
          .where((item) => !item.checked)
          .toList(growable: false);

      if (unchecked.isNotEmpty) {
        final choice = await _showSheet<UncheckedChoice>(
          ShoppingUncheckedItemsSheet(uncheckedCount: unchecked.length),
        );
        if (!mounted || choice == null) return;

        switch (choice) {
          case UncheckedChoice.checkAll:
            for (final item in unchecked) {
              await detailController.toggleItemChecked(
                item.id,
                ShoppingItemStatus.checked,
              );
            }
            break;
          case UncheckedChoice.moveToNew:
            final sourceName =
                detailState.list?.name ?? l10n.shoppingListsTitle;
            final newList = await ref
                .read(shoppingRepositoryProvider)
                .createList(
                  ShoppingListCreate(
                    name: l10n.shoppingContinuedListName(sourceName),
                  ),
                );
            for (final item in unchecked) {
              await detailController.moveItemTo(item.id, newList.id);
            }
            break;
          case UncheckedChoice.ignore:
            break;
        }
        if (!mounted) return;
      }

      final unlinked = await detailController.loadUnlinkedItems();
      if (!mounted) return;

      CompleteListRequest? request;
      if (unlinked.isNotEmpty) {
        final actions = await _showSheet<List<CompleteItemAction>>(
          ShoppingUnlinkedItemsSheet(unlinkedItems: unlinked),
        );
        if (!mounted || actions == null) return;
        request = CompleteListRequest(itemActions: actions);
      }

      final completed = await detailController.completeList(request: request);
      if (!mounted) return;

      final canLogExpense = ref
          .read(usableModulesProvider)
          .contains(HoomiModule.expenses.id);
      await _showSheet<void>(
        ShoppingCompletionSummary(
          list: completed,
          onLogExpense: canLogExpense
              ? () {
                  Navigator.of(context).pop();
                  context.push(
                    expenseCreateUri(
                      amount: completed.actualTotal / 100,
                      comment: completed.name,
                    ),
                  );
                }
              : null,
        ),
      );
      if (!mounted) return;

      if (completed.sourceTemplateId != null) {
        final newItems = await detailController.loadNewItems();
        if (!mounted) return;
        if (newItems.isNotEmpty) {
          await _showSheet<void>(
            ShoppingNewItemsSheet(listId: widget.listId, newItems: newItems),
          );
        }
      }
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListCompleteFailure);
    }
  }

  Future<void> _archive() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .archive();
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListArchived);
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListArchiveFailure);
    }
  }

  Future<void> _saveAsTemplate() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final template = await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .saveAsTemplate();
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
      final newItems = await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .loadNewItems();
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
    final l10n = AppLocalizations.of(context)!;
    final format = await _showSheet<_ShareFormat>(
      _ShareFormatSheet(l10n: l10n),
    );
    if (!mounted || format == null) return;
    await _share(format);
  }

  Future<void> _share(_ShareFormat format) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final detail = ref.read(shoppingDetailControllerProvider(widget.listId));
      final list = detail.list;
      if (list == null) return;
      final visibleItems = _filterItems(detail.items);

      if (format == _ShareFormat.text) {
        await Share.share(_toText(list, visibleItems), subject: list.name);
        return;
      }

      final extension = format == _ShareFormat.csv ? 'csv' : 'json';
      final mimeType = format == _ShareFormat.csv
          ? 'text/csv'
          : 'application/json';
      final body = format == _ShareFormat.csv
          ? _toCsv(list, visibleItems)
          : _toJson(list, visibleItems);
      final directory = await getTemporaryDirectory();
      final filename = '${_safeFileName(list.name)}.$extension';
      final file = File('${directory.path}/$filename');
      await file.writeAsString(body);
      await Share.shareXFiles([
        XFile(file.path, mimeType: mimeType, name: filename),
      ], subject: list.name);
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingShareFailure);
    }
  }

  String _toText(ShoppingListOut list, List<ShoppingItemOut> items) {
    final buffer = StringBuffer('${list.name}\n');
    if (list.description.isNotEmpty) buffer.writeln(list.description);
    buffer.writeln('---');
    for (final item in items) {
      final mark = item.checked ? '[x]' : '[ ]';
      buffer.writeln('$mark ${item.name} ${item.quantity} ${item.unit}'.trim());
    }
    return buffer.toString();
  }

  String _toCsv(ShoppingListOut list, List<ShoppingItemOut> items) {
    final buffer = StringBuffer('checked,name,quantity,unit,notes\n');
    for (final item in items) {
      buffer.writeln(
        '${item.checked},${_escapeCsv(item.name)},${item.quantity},'
        '${_escapeCsv(item.unit)},${_escapeCsv(item.notes)}',
      );
    }
    return buffer.toString();
  }

  String _escapeCsv(String value) {
    final escaped = value.replaceAll('\"', '\"\"');
    return '"$escaped"';
  }

  String _toJson(ShoppingListOut list, List<ShoppingItemOut> items) {
    return jsonEncode({
      'name': list.name,
      'description': list.description,
      'items': items
          .map(
            (item) => {
              'checked': item.checked,
              'name': item.name,
              'quantity': item.quantity,
              'unit': item.unit,
              'notes': item.notes,
              'category': item.category,
              'stores': item.stores.map((store) => store.id).toList(),
            },
          )
          .toList(),
    });
  }

  String _safeFileName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'shopping_list';
    return trimmed.replaceAll(RegExp(r'[^A-Za-z0-9._-]+'), '_');
  }

  Future<void> _showDeleteConfirm(String? name) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shoppingListDeleteConfirmTitle(name ?? '')),
        content: Text(l10n.shoppingListDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.shoppingActionCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.shoppingActionDelete),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .deleteList();
      if (!mounted) return;
      ref.invalidate(shoppingListsControllerProvider);
      context.pop();
      messenger.showSnackBar(SnackBar(content: Text(l10n.shoppingListDeleted)));
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingListDeleteFailure);
    }
  }

  Future<void> _confirmDeleteItem(
    ShoppingItemOut item,
    ShoppingDetailController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shoppingItemDeleteConfirmTitle(item.name)),
        content: Text(l10n.shoppingItemDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.shoppingActionCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.shoppingActionDelete),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    _setItemPending(item.id, true);
    try {
      await controller.removeItem(item.id);
      if (!mounted) return;
      _showSnackBar(l10n.shoppingItemDeleted);
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingItemDeleteFailure);
    } finally {
      if (mounted) _setItemPending(item.id, false);
    }
  }

  Future<void> _onToggleItem(ShoppingItemOut item) async {
    if (_pendingItemIds.contains(item.id)) return;
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(
      shoppingDetailControllerProvider(widget.listId).notifier,
    );

    _setItemPending(item.id, true);
    try {
      if (item.checked) {
        await controller.toggleItemChecked(item.id, ShoppingItemStatus.pending);
        return;
      }

      await showDialog<bool>(
        context: context,
        builder: (_) =>
            ShoppingToggleCaptureDialog(listId: widget.listId, item: item),
      );
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(l10n.shoppingItemToggleFailure);
    } finally {
      if (mounted) _setItemPending(item.id, false);
    }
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

  List<ShoppingItemOut> _filteredSorted(List<ShoppingItemOut> items) {
    final filtered = _filterItems(items);
    Map<String, int>? orderMap;
    if (_sort == ItemSort.custom) {
      final order = _effectiveCustomOrder(items);
      orderMap = {
        for (var index = 0; index < order.length; index++) order[index]: index,
      };
    }

    filtered.sort((a, b) {
      switch (_sort) {
        case ItemSort.nameAsc:
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
        case ItemSort.qtyAsc:
          return a.quantity.compareTo(b.quantity);
        case ItemSort.originAsc:
          return a.origin.toLowerCase().compareTo(b.origin.toLowerCase());
        case ItemSort.custom:
          final indexA = orderMap?[a.id] ?? 1 << 30;
          final indexB = orderMap?[b.id] ?? 1 << 30;
          return indexA.compareTo(indexB);
      }
    });
    return filtered;
  }

  List<String> _effectiveCustomOrder(List<ShoppingItemOut> allItems) {
    final currentIds = allItems.map((item) => item.id).toList(growable: false);
    final currentSet = currentIds.toSet();
    final saved = _customOrderIds ?? const <String>[];
    return [
      ...saved.where(currentSet.contains),
      ...currentIds.where((id) => !saved.contains(id)),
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

  void _clearFilters() {
    setState(() {
      _categoryFilter = null;
      _storeFilter = null;
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _handleDetailAction(_DetailAction action) async {
    switch (action) {
      case _DetailAction.complete:
        await _runDetailAction(action, _completeWithUnlinkedSheet);
        break;
      case _DetailAction.archive:
        await _runDetailAction(action, _archive);
        break;
      case _DetailAction.saveAsTemplate:
        await _runDetailAction(action, _saveAsTemplate);
        break;
      case _DetailAction.syncNewItems:
        await _runDetailAction(action, _openSyncNewItemsSheet);
        break;
      case _DetailAction.share:
        await _runDetailAction(action, _showShareSheet);
        break;
      case _DetailAction.delete:
        await _runDetailAction(
          action,
          () => _showDeleteConfirm(
            ref
                .read(shoppingDetailControllerProvider(widget.listId))
                .list
                ?.name,
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(shoppingDetailControllerProvider(widget.listId));
    final controller = ref.read(
      shoppingDetailControllerProvider(widget.listId).notifier,
    );
    final storesState = ref.watch(shoppingStoresControllerProvider);

    if (state.status == ShoppingDetailStatus.loading && state.items.isEmpty) {
      return Scaffold(
        appBar: widget.showAppBar ? _buildAppBar(context) : null,
        body: SafeArea(child: LoadingView(message: l10n.shoppingLoadingList)),
      );
    }

    if (state.status == ShoppingDetailStatus.notFound) {
      return Scaffold(
        appBar: widget.showAppBar ? _buildAppBar(context) : null,
        body: SafeArea(child: ErrorView(message: l10n.shoppingListNotFound)),
      );
    }

    if (state.status == ShoppingDetailStatus.failure && state.items.isEmpty) {
      return Scaffold(
        appBar: widget.showAppBar ? _buildAppBar(context) : null,
        body: SafeArea(
          child: ErrorView(
            message: l10n.shoppingLoadFailure,
            onRetry: controller.retry,
            retryLabel: l10n.shoppingRetry,
          ),
        ),
      );
    }

    final list = state.list;
    final isTemplateDerived = list?.sourceTemplateId != null;
    final isActive = list?.status == ShoppingListStatus.active;
    final isCompleted = list?.status == ShoppingListStatus.completed;
    final visibleItems = _filteredSorted(state.items);
    final categories =
        state.items
            .map((item) => item.category)
            .where((category) => category.isNotEmpty)
            .toSet()
            .toList()
          ..sort();
    final compactFab = MediaQuery.sizeOf(context).width < 840;

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
      floatingActionButton: isActive && compactFab
          ? FloatingActionButton.extended(
              tooltip: l10n.shoppingAddItemTooltip,
              onPressed: () =>
                  _showSheet<void>(ShoppingAddItemSheet(listId: widget.listId)),
              icon: const Icon(Icons.add),
              label: Text(l10n.shoppingAddItem),
            )
          : null,
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final expanded = constraints.maxWidth >= 840;
              final content = expanded
                  ? _buildExpandedLayout(
                      context: context,
                      state: state,
                      controller: controller,
                      visibleItems: visibleItems,
                      stores: storesState.stores,
                      categories: categories,
                      isActive: isActive,
                      isCompleted: isCompleted,
                      isTemplateDerived: isTemplateDerived,
                    )
                  : _buildCompactLayout(
                      context: context,
                      state: state,
                      controller: controller,
                      visibleItems: visibleItems,
                      stores: storesState.stores,
                      categories: categories,
                      isActive: isActive,
                      isCompleted: isCompleted,
                      isTemplateDerived: isTemplateDerived,
                    );

              return HoomiOneUiResponsiveContent(
                maxWidth: expanded ? 1440 : 820,
                child: content,
              );
            },
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(leading: const BackButton());
  }

  Widget _buildCompactLayout({
    required BuildContext context,
    required ShoppingDetailState state,
    required ShoppingDetailController controller,
    required List<ShoppingItemOut> visibleItems,
    required List<StoreOut> stores,
    required List<String> categories,
    required bool isActive,
    required bool isCompleted,
    required bool isTemplateDerived,
  }) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: _DetailHeader(
            state: state,
            compactActions: true,
            runningAction: _runningAction,
            actions: _availableActions(
              isActive: isActive,
              isCompleted: isCompleted,
              isTemplateDerived: isTemplateDerived,
            ),
            onAction: _handleDetailAction,
            onStartTrip: () =>
                context.push(Routes.shoppingListTrip_(id: widget.listId)),
          ),
        ),
        if (state.status == ShoppingDetailStatus.failure)
          SliverToBoxAdapter(
            child: _DetailLoadWarning(onRetry: controller.retry),
          ),
        if (state.status == ShoppingDetailStatus.loading)
          const SliverToBoxAdapter(child: LinearProgressIndicator()),
        if (state.list != null)
          SliverToBoxAdapter(child: ShoppingBudgetBar(list: state.list!)),
        const SliverToBoxAdapter(child: _SeasonalBanner()),
        SliverToBoxAdapter(
          child: _ShopAtStoreButtons(listId: widget.listId, stores: stores),
        ),
        SliverToBoxAdapter(
          child: _FilterStrip(
            category: _categoryFilter,
            store: _storeFilter,
            sort: _sort,
            stores: stores,
            categories: categories,
            onCategory: (value) => setState(() => _categoryFilter = value),
            onStore: (value) => setState(() => _storeFilter = value),
            onSort: (sort) {
              setState(() {
                _sort = sort;
                _sortChanged = true;
              });
              unawaited(_saveSortPreference(sort));
            },
            onClear: _hasFilters ? _clearFilters : null,
          ),
        ),
        if (isActive)
          SliverToBoxAdapter(child: _InlineAddRow(listId: widget.listId)),
        ..._buildItemSlivers(
          context: context,
          visibleItems: visibleItems,
          allItems: state.items,
          controller: controller,
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 104)),
      ],
    );
  }

  Widget _buildExpandedLayout({
    required BuildContext context,
    required ShoppingDetailState state,
    required ShoppingDetailController controller,
    required List<ShoppingItemOut> visibleItems,
    required List<StoreOut> stores,
    required List<String> categories,
    required bool isActive,
    required bool isCompleted,
    required bool isTemplateDerived,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _DetailHeader(
          state: state,
          compactActions: false,
          runningAction: _runningAction,
          actions: const [],
          onAction: _handleDetailAction,
          onStartTrip: () =>
              context.push(Routes.shoppingListTrip_(id: widget.listId)),
        ),
        if (state.status == ShoppingDetailStatus.failure)
          _DetailLoadWarning(onRetry: controller.retry),
        if (state.status == ShoppingDetailStatus.loading)
          const LinearProgressIndicator(),
        Expanded(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              HoomiSpacing.sm,
              HoomiSpacing.lg,
              HoomiSpacing.lg,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 330,
                  child: _OverviewPane(
                    state: state,
                    stores: stores,
                    actions: _availableActions(
                      isActive: isActive,
                      isCompleted: isCompleted,
                      isTemplateDerived: isTemplateDerived,
                    ),
                    runningAction: _runningAction,
                    onAction: _handleDetailAction,
                    onStartTrip: () => context.push(
                      Routes.shoppingListTrip_(id: widget.listId),
                    ),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.lg),
                Expanded(
                  child: _ItemsPane(
                    listId: widget.listId,
                    state: state,
                    controller: controller,
                    visibleItems: visibleItems,
                    stores: stores,
                    categories: categories,
                    category: _categoryFilter,
                    store: _storeFilter,
                    sort: _sort,
                    isActive: isActive,
                    hasFilters: _hasFilters,
                    pendingItemIds: _pendingItemIds,
                    onCategory: (value) =>
                        setState(() => _categoryFilter = value),
                    onStore: (value) => setState(() => _storeFilter = value),
                    onSort: (sort) {
                      setState(() {
                        _sort = sort;
                        _sortChanged = true;
                      });
                      unawaited(_saveSortPreference(sort));
                    },
                    onClearFilters: _clearFilters,
                    onToggleItem: _onToggleItem,
                    onItemAction: (item, action) =>
                        _handleItemAction(item, action, controller),
                    onReorder: (oldIndex, newIndex) => _reorderVisibleItems(
                      oldIndex,
                      newIndex,
                      visibleItems,
                      state.items,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildItemSlivers({
    required BuildContext context,
    required List<ShoppingItemOut> visibleItems,
    required List<ShoppingItemOut> allItems,
    required ShoppingDetailController controller,
  }) {
    final l10n = AppLocalizations.of(context)!;
    if (visibleItems.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: EmptyStateView(
              icon: _hasFilters
                  ? Icons.filter_alt_off_outlined
                  : Icons.shopping_cart_outlined,
              title: _hasFilters
                  ? l10n.shoppingNoItemsMatchFilters
                  : l10n.shoppingListEmpty,
              subtitle: _hasFilters
                  ? l10n.shoppingNoItemsMatchFiltersSubtitle
                  : l10n.shoppingListEmptySubtitle,
              action: _hasFilters
                  ? OutlinedButton.icon(
                      onPressed: _clearFilters,
                      icon: const Icon(Icons.filter_alt_off),
                      label: Text(l10n.shoppingClearFilters),
                    )
                  : null,
            ),
          ),
        ),
      ];
    }

    if (_sort == ItemSort.custom) {
      return [
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xs,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          sliver: SliverReorderableList(
            itemCount: visibleItems.length,
            onReorder: (oldIndex, newIndex) => _reorderVisibleItems(
              oldIndex,
              newIndex,
              visibleItems,
              allItems,
            ),
            itemBuilder: (context, index) {
              final item = visibleItems[index];
              return _ShoppingItemTile(
                key: ValueKey(item.id),
                item: item,
                index: index,
                reorderable: true,
                pending: _pendingItemIds.contains(item.id),
                onToggle: () => _onToggleItem(item),
                onAction: (action) =>
                    _handleItemAction(item, action, controller),
              );
            },
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.xs,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        sliver: SliverList.separated(
          itemCount: visibleItems.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final item = visibleItems[index];
            return _ShoppingItemTile(
              key: ValueKey(item.id),
              item: item,
              index: index,
              reorderable: false,
              pending: _pendingItemIds.contains(item.id),
              onToggle: () => _onToggleItem(item),
              onAction: (action) => _handleItemAction(item, action, controller),
            );
          },
        ),
      ),
    ];
  }

  Future<void> _handleItemAction(
    ShoppingItemOut item,
    _ItemAction action,
    ShoppingDetailController controller,
  ) async {
    switch (action) {
      case _ItemAction.edit:
        await _showSheet<void>(
          ShoppingAddItemSheet(listId: widget.listId, existingItem: item),
        );
        break;
      case _ItemAction.move:
        await _showSheet<void>(
          ShoppingMoveItemSheet(currentListId: widget.listId, itemId: item.id),
        );
        break;
      case _ItemAction.photo:
        await _showSheet<void>(
          ShoppingItemPhotoSheet(listId: widget.listId, item: item),
        );
        break;
      case _ItemAction.delete:
        await _confirmDeleteItem(item, controller);
        break;
    }
  }

  List<_DetailAction> _availableActions({
    required bool isActive,
    required bool isCompleted,
    required bool isTemplateDerived,
  }) {
    return [
      if (isActive) _DetailAction.complete,
      if (isActive || isCompleted) _DetailAction.archive,
      if (isActive) _DetailAction.saveAsTemplate,
      if (isTemplateDerived && (isActive || isCompleted))
        _DetailAction.syncNewItems,
      _DetailAction.share,
      _DetailAction.delete,
    ];
  }
}

class _DetailHeader extends StatelessWidget {
  const _DetailHeader({
    required this.state,
    required this.compactActions,
    required this.runningAction,
    required this.actions,
    required this.onAction,
    required this.onStartTrip,
  });

  final ShoppingDetailState state;
  final bool compactActions;
  final _DetailAction? runningAction;
  final List<_DetailAction> actions;
  final ValueChanged<_DetailAction> onAction;
  final VoidCallback onStartTrip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final list = state.list;
    final title = list?.name ?? l10n.shoppingListsTitle;
    final statusLabel = _statusLabel(context, list?.status);

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.lg,
        HoomiSpacing.lg,
        HoomiSpacing.lg,
        HoomiSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (list?.description.isNotEmpty ?? false) ...[
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        list!.description,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              if (compactActions) ...[
                IconButton(
                  icon: const Icon(Icons.directions_walk_outlined),
                  tooltip: l10n.shoppingStartTripTooltip,
                  onPressed: runningAction == null ? onStartTrip : null,
                ),
                PopupMenuButton<_DetailAction>(
                  tooltip: l10n.shoppingMoreActions,
                  enabled: runningAction == null,
                  onSelected: onAction,
                  itemBuilder: (_) => [
                    for (final action in actions)
                      _detailMenuItem(context, action),
                  ],
                ),
              ] else
                ShoppingSSEIndicator(
                  isSseConnected: state.isSseConnected,
                  connectedUsers: state.connectedUsers,
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (statusLabel != null)
                Chip(
                  avatar: const Icon(Icons.circle, size: 10),
                  label: Text(statusLabel),
                  visualDensity: VisualDensity.compact,
                ),
              if (list != null)
                Chip(
                  avatar: const Icon(Icons.checklist_outlined, size: 18),
                  label: Text(
                    l10n.shoppingHeaderCheckedCount(
                      list.checkedCount,
                      list.itemCount,
                    ),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              if (compactActions)
                ShoppingSSEIndicator(
                  isSseConnected: state.isSseConnected,
                  connectedUsers: state.connectedUsers,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OverviewPane extends StatelessWidget {
  const _OverviewPane({
    required this.state,
    required this.stores,
    required this.actions,
    required this.runningAction,
    required this.onAction,
    required this.onStartTrip,
  });

  final ShoppingDetailState state;
  final List<StoreOut> stores;
  final List<_DetailAction> actions;
  final _DetailAction? runningAction;
  final ValueChanged<_DetailAction> onAction;
  final VoidCallback onStartTrip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          if (state.list != null) ShoppingBudgetBar(list: state.list!),
          const _SeasonalBanner(),
          _ShopAtStoreButtons(listId: state.list?.id ?? '', stores: stores),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton.icon(
            onPressed: runningAction == null ? onStartTrip : null,
            icon: const Icon(Icons.directions_walk_outlined),
            label: Text(l10n.shoppingStartTripTooltip),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          for (final action in actions) ...[
            _DetailActionButton(
              action: action,
              busy: runningAction == action,
              enabled: runningAction == null,
              onPressed: () => onAction(action),
            ),
            const SizedBox(height: HoomiSpacing.xs),
          ],
        ],
      ),
    );
  }
}

class _ItemsPane extends StatelessWidget {
  const _ItemsPane({
    required this.listId,
    required this.state,
    required this.controller,
    required this.visibleItems,
    required this.stores,
    required this.categories,
    required this.category,
    required this.store,
    required this.sort,
    required this.isActive,
    required this.hasFilters,
    required this.pendingItemIds,
    required this.onCategory,
    required this.onStore,
    required this.onSort,
    required this.onClearFilters,
    required this.onToggleItem,
    required this.onItemAction,
    required this.onReorder,
  });

  final String listId;
  final ShoppingDetailState state;
  final ShoppingDetailController controller;
  final List<ShoppingItemOut> visibleItems;
  final List<StoreOut> stores;
  final List<String> categories;
  final String? category;
  final String? store;
  final ItemSort sort;
  final bool isActive;
  final bool hasFilters;
  final Set<String> pendingItemIds;
  final ValueChanged<String?> onCategory;
  final ValueChanged<String?> onStore;
  final ValueChanged<ItemSort> onSort;
  final VoidCallback onClearFilters;
  final ValueChanged<ShoppingItemOut> onToggleItem;
  final void Function(ShoppingItemOut, _ItemAction) onItemAction;
  final void Function(int, int) onReorder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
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
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      showDragHandle: true,
                      builder: (_) => ShoppingAddItemSheet(listId: listId),
                    ),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.shoppingAddItem),
                  ),
              ],
            ),
          ),
          _FilterStrip(
            category: category,
            store: store,
            sort: sort,
            stores: stores,
            categories: categories,
            onCategory: onCategory,
            onStore: onStore,
            onSort: onSort,
            onClear: hasFilters ? onClearFilters : null,
          ),
          if (isActive) _InlineAddRow(listId: listId),
          const Divider(height: 1),
          Expanded(child: _buildList(context)),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (visibleItems.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: hasFilters
              ? Icons.filter_alt_off_outlined
              : Icons.shopping_cart_outlined,
          title: hasFilters
              ? l10n.shoppingNoItemsMatchFilters
              : l10n.shoppingListEmpty,
          subtitle: hasFilters
              ? l10n.shoppingNoItemsMatchFiltersSubtitle
              : l10n.shoppingListEmptySubtitle,
          action: hasFilters
              ? OutlinedButton.icon(
                  onPressed: onClearFilters,
                  icon: const Icon(Icons.filter_alt_off),
                  label: Text(l10n.shoppingClearFilters),
                )
              : null,
        ),
      );
    }

    if (sort == ItemSort.custom) {
      return ReorderableListView.builder(
        buildDefaultDragHandles: false,
        itemCount: visibleItems.length,
        onReorder: onReorder,
        itemBuilder: (context, index) {
          final item = visibleItems[index];
          return _ShoppingItemTile(
            key: ValueKey(item.id),
            item: item,
            index: index,
            reorderable: true,
            pending: pendingItemIds.contains(item.id),
            onToggle: () => onToggleItem(item),
            onAction: (action) => onItemAction(item, action),
          );
        },
      );
    }

    return ListView.separated(
      itemCount: visibleItems.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = visibleItems[index];
        return _ShoppingItemTile(
          key: ValueKey(item.id),
          item: item,
          index: index,
          reorderable: false,
          pending: pendingItemIds.contains(item.id),
          onToggle: () => onToggleItem(item),
          onAction: (action) => onItemAction(item, action),
        );
      },
    );
  }
}

class _ShoppingItemTile extends StatelessWidget {
  const _ShoppingItemTile({
    super.key,
    required this.item,
    required this.index,
    required this.reorderable,
    required this.pending,
    required this.onToggle,
    required this.onAction,
  });

  final ShoppingItemOut item;
  final int index;
  final bool reorderable;
  final bool pending;
  final VoidCallback onToggle;
  final ValueChanged<_ItemAction> onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return CheckboxListTile(
      value: item.checked,
      enabled: !pending,
      onChanged: (_) => onToggle(),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.sm,
        HoomiSpacing.xs,
        HoomiSpacing.xs,
        HoomiSpacing.xs,
      ),
      title: Text(
        item.name,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          decoration: item.checked ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text('${item.quantity} ${item.unit}'.trim()),
      secondary: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (pending)
            const Padding(
              padding: EdgeInsets.all(HoomiSpacing.sm),
              child: SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          PopupMenuButton<_ItemAction>(
            enabled: !pending,
            tooltip: l10n.shoppingItemMoreActions(item.name),
            onSelected: onAction,
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _ItemAction.edit,
                child: Text(l10n.shoppingItemMenuEdit),
              ),
              PopupMenuItem(
                value: _ItemAction.move,
                child: Text(l10n.shoppingItemMenuMove),
              ),
              PopupMenuItem(
                value: _ItemAction.photo,
                child: Text(l10n.shoppingItemMenuPhoto),
              ),
              PopupMenuItem(
                value: _ItemAction.delete,
                child: Text(l10n.shoppingItemMenuDelete),
              ),
            ],
          ),
          if (reorderable)
            ReorderableDragStartListener(
              index: index,
              child: Tooltip(
                message: l10n.shoppingReorderItem,
                child: const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.sm),
                  child: Icon(Icons.drag_indicator),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _InlineAddRow extends ConsumerStatefulWidget {
  const _InlineAddRow({required this.listId});

  final String listId;

  @override
  ConsumerState<_InlineAddRow> createState() => _InlineAddRowState();
}

class _InlineAddRowState extends ConsumerState<_InlineAddRow> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  String? _errorText;
  bool _submitting = false;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    if (_submitting) return;
    final l10n = AppLocalizations.of(context)!;
    final name = _controller.text.trim();
    if (name.isEmpty) {
      setState(() => _errorText = l10n.shoppingItemNameRequired);
      _focusNode.requestFocus();
      return;
    }

    setState(() {
      _submitting = true;
      _errorText = null;
    });
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .addItem(ShoppingItemCreate(name: name, quantity: 1, unit: 'pieces'));
      if (!mounted) return;
      _controller.clear();
      _focusNode.requestFocus();
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorText = l10n.shoppingItemAddFailure);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(
          hintText: l10n.shoppingInlineAddHint,
          errorText: _errorText,
          suffixIcon: IconButton(
            icon: _submitting
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add),
            onPressed: _submitting ? null : _add,
            tooltip: l10n.shoppingInlineAddTooltip,
          ),
        ),
        onChanged: (_) {
          if (_errorText != null) setState(() => _errorText = null);
        },
        onSubmitted: (_) => _add(),
      ),
    );
  }
}

class _FilterStrip extends StatelessWidget {
  const _FilterStrip({
    required this.category,
    required this.store,
    required this.sort,
    required this.stores,
    required this.categories,
    required this.onCategory,
    required this.onStore,
    required this.onSort,
    required this.onClear,
  });

  final String? category;
  final String? store;
  final ItemSort sort;
  final List<StoreOut> stores;
  final List<String> categories;
  final ValueChanged<String?> onCategory;
  final ValueChanged<String?> onStore;
  final ValueChanged<ItemSort> onSort;
  final VoidCallback? onClear;

  static const _clearFilter = '__clear_filter__';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String? selectedStoreName;
    for (final candidate in stores) {
      if (candidate.id == store) {
        selectedStoreName = candidate.name;
        break;
      }
    }

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        HoomiSpacing.xs,
      ),
      child: Wrap(
        spacing: HoomiSpacing.xs,
        runSpacing: HoomiSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          PopupMenuButton<String>(
            tooltip: l10n.shoppingFilterAllCategories,
            enabled: categories.isNotEmpty,
            onSelected: (value) =>
                onCategory(value == _clearFilter ? null : value),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _clearFilter,
                child: Text(l10n.shoppingFilterAllCategories),
              ),
              for (final candidate in categories)
                PopupMenuItem(value: candidate, child: Text(candidate)),
            ],
            child: _FilterChipSurface(
              icon: Icons.category_outlined,
              label: category ?? l10n.shoppingFilterAllCategories,
              selected: category != null,
            ),
          ),
          PopupMenuButton<String>(
            tooltip: l10n.shoppingFilterAllStores,
            enabled: stores.isNotEmpty,
            onSelected: (value) =>
                onStore(value == _clearFilter ? null : value),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _clearFilter,
                child: Text(l10n.shoppingFilterAllStores),
              ),
              for (final candidate in stores)
                PopupMenuItem(value: candidate.id, child: Text(candidate.name)),
            ],
            child: _FilterChipSurface(
              icon: Icons.store_outlined,
              label: selectedStoreName ?? l10n.shoppingFilterAllStores,
              selected: store != null,
            ),
          ),
          PopupMenuButton<ItemSort>(
            tooltip: l10n.shoppingFilterSort,
            onSelected: onSort,
            itemBuilder: (_) => [
              PopupMenuItem(
                value: ItemSort.nameAsc,
                child: Text(l10n.shoppingFilterSortName),
              ),
              PopupMenuItem(
                value: ItemSort.qtyAsc,
                child: Text(l10n.shoppingFilterSortQty),
              ),
              PopupMenuItem(
                value: ItemSort.originAsc,
                child: Text(l10n.shoppingFilterSortOrigin),
              ),
              PopupMenuItem(
                value: ItemSort.custom,
                child: Text(l10n.shoppingFilterSortCustom),
              ),
            ],
            child: _FilterChipSurface(
              icon: Icons.sort,
              label: _sortLabel(l10n, sort),
              selected: sort != ItemSort.nameAsc,
            ),
          ),
          if (onClear != null)
            TextButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.filter_alt_off),
              label: Text(l10n.shoppingClearFilters),
            ),
        ],
      ),
    );
  }

  String _sortLabel(AppLocalizations l10n, ItemSort value) {
    return switch (value) {
      ItemSort.nameAsc => l10n.shoppingFilterSortName,
      ItemSort.qtyAsc => l10n.shoppingFilterSortQty,
      ItemSort.originAsc => l10n.shoppingFilterSortOrigin,
      ItemSort.custom => l10n.shoppingFilterSortCustom,
    };
  }
}

class _FilterChipSurface extends StatelessWidget {
  const _FilterChipSurface({
    required this.icon,
    required this.label,
    required this.selected,
  });

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: selected
          ? theme.colorScheme.secondaryContainer
          : theme.colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: HoomiSpacing.xs),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 180),
              child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            const Icon(Icons.arrow_drop_down, size: 18),
          ],
        ),
      ),
    );
  }
}

class _SeasonalBanner extends ConsumerWidget {
  const _SeasonalBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seasonal = ref.watch(seasonalProvider(DateTime.now().month));
    final suggestions =
        seasonal.value?.suggestions.take(3).toList() ?? const <SeasonalItem>[];
    if (suggestions.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        HoomiSpacing.xs,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.eco_outlined,
                color: theme.colorScheme.onSecondaryContainer,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.shoppingSeasonalInSeason(
                    suggestions.map((item) => item.name).join(', '),
                  ),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShopAtStoreButtons extends StatelessWidget {
  const _ShopAtStoreButtons({required this.listId, required this.stores});

  final String listId;
  final List<StoreOut> stores;

  @override
  Widget build(BuildContext context) {
    if (stores.isEmpty || listId.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        HoomiSpacing.xs,
      ),
      child: Wrap(
        spacing: HoomiSpacing.xs,
        runSpacing: HoomiSpacing.xs,
        children: [
          for (final store in stores)
            OutlinedButton.icon(
              icon: const Icon(Icons.storefront_outlined, size: 18),
              label: Text(l10n.shoppingShopAtStore(store.name)),
              onPressed: () => context.push(
                '${Routes.shoppingListTrip_(id: listId)}?storeId='
                '${Uri.encodeComponent(store.id)}',
              ),
            ),
        ],
      ),
    );
  }
}

class _DetailLoadWarning extends StatelessWidget {
  const _DetailLoadWarning({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.lg,
      ),
      child: Material(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.sm,
            HoomiSpacing.sm,
          ),
          child: Row(
            children: [
              Icon(
                Icons.cloud_off_outlined,
                color: theme.colorScheme.onErrorContainer,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.shoppingDetailShowingCachedData,
                  style: TextStyle(color: theme.colorScheme.onErrorContainer),
                ),
              ),
              TextButton(onPressed: onRetry, child: Text(l10n.shoppingRetry)),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailActionButton extends StatelessWidget {
  const _DetailActionButton({
    required this.action,
    required this.busy,
    required this.enabled,
    required this.onPressed,
  });

  final _DetailAction action;
  final bool busy;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final destructive = action == _DetailAction.delete;
    final label = _detailActionLabel(context, action);
    final icon = _detailActionIcon(action);

    if (destructive) {
      return OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.error,
        ),
        onPressed: enabled ? onPressed : null,
        icon: busy
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(icon),
        label: Text(label),
      );
    }

    return OutlinedButton.icon(
      onPressed: enabled ? onPressed : null,
      icon: busy
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(icon),
      label: Text(label),
    );
  }
}

class _ShareFormatSheet extends StatelessWidget {
  const _ShareFormatSheet({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ConstrainedBox(
        constraints: shoppingModalConstraints(context),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xs,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          children: [
            Text(
              l10n.shoppingShareHeading,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            ListTile(
              leading: const Icon(Icons.text_snippet_outlined),
              title: Text(l10n.shoppingShareText),
              onTap: () => Navigator.of(context).pop(_ShareFormat.text),
            ),
            ListTile(
              leading: const Icon(Icons.table_chart_outlined),
              title: Text(l10n.shoppingShareCsv),
              onTap: () => Navigator.of(context).pop(_ShareFormat.csv),
            ),
            ListTile(
              leading: const Icon(Icons.data_object_outlined),
              title: Text(l10n.shoppingShareJson),
              onTap: () => Navigator.of(context).pop(_ShareFormat.json),
            ),
          ],
        ),
      ),
    );
  }
}

PopupMenuItem<_DetailAction> _detailMenuItem(
  BuildContext context,
  _DetailAction action,
) {
  final destructive = action == _DetailAction.delete;
  return PopupMenuItem(
    value: action,
    child: Row(
      children: [
        Icon(
          _detailActionIcon(action),
          color: destructive ? Theme.of(context).colorScheme.error : null,
        ),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Text(
            _detailActionLabel(context, action),
            style: destructive
                ? TextStyle(color: Theme.of(context).colorScheme.error)
                : null,
          ),
        ),
      ],
    ),
  );
}

String _detailActionLabel(BuildContext context, _DetailAction action) {
  final l10n = AppLocalizations.of(context)!;
  return switch (action) {
    _DetailAction.complete => l10n.shoppingCompleteListAction,
    _DetailAction.archive => l10n.shoppingArchiveAction,
    _DetailAction.saveAsTemplate => l10n.shoppingSaveAsTemplate,
    _DetailAction.syncNewItems => l10n.shoppingSyncToTemplate,
    _DetailAction.share => l10n.shoppingShareHeading,
    _DetailAction.delete => l10n.shoppingDeleteListAction,
  };
}

IconData _detailActionIcon(_DetailAction action) => switch (action) {
  _DetailAction.complete => Icons.task_alt_outlined,
  _DetailAction.archive => Icons.archive_outlined,
  _DetailAction.saveAsTemplate => Icons.bookmark_add_outlined,
  _DetailAction.syncNewItems => Icons.sync,
  _DetailAction.share => Icons.share_outlined,
  _DetailAction.delete => Icons.delete_outline,
};

String? _statusLabel(BuildContext context, ShoppingListStatus? status) {
  final l10n = AppLocalizations.of(context)!;
  return switch (status) {
    ShoppingListStatus.active => l10n.shoppingListTabActive,
    ShoppingListStatus.completed => l10n.shoppingListTabCompleted,
    ShoppingListStatus.archived => l10n.shoppingListTabArchived,
    null => null,
  };
}
