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
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_analytics_controller.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_lists_controller.dart';
import '../data/shopping_repository.dart';
import '../models/shopping_models.dart';
import '../data/shopping_stores_controller.dart';
import 'widgets/shopping_add_item_sheet.dart';
import 'widgets/shopping_budget_bar.dart';
import 'widgets/shopping_completion_summary.dart';
import 'widgets/shopping_item_photo_sheet.dart';
import 'widgets/shopping_move_item_sheet.dart';
import 'widgets/shopping_new_items_sheet.dart';
import 'widgets/shopping_sse_indicator.dart';
import 'widgets/shopping_toggle_capture_dialog.dart';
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

class ShoppingListDetailScreen extends ConsumerStatefulWidget {
  const ShoppingListDetailScreen({super.key, required this.listId});

  final String listId;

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

  String get _sortPreferenceKey => 'shopping_list_sort_${widget.listId}';
  String get _customOrderPreferenceKey =>
      'shopping_list_custom_order_${widget.listId}';

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = ref.read(appPreferencesStoreProvider);
    ItemSort? sort;
    List<String>? order;
    try {
      sort = _ItemSortCodec.fromKey(await prefs.getString(_sortPreferenceKey));
    } catch (_) {}
    try {
      final rawOrder = await prefs.getString(_customOrderPreferenceKey);
      if (rawOrder != null) {
        final decoded = jsonDecode(rawOrder);
        if (decoded is List) order = decoded.whereType<String>().toList();
      }
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      if (!_sortChanged && sort != null) _sort = sort;
      if (!_customOrderChanged) _customOrderIds = order;
    });
  }

  Future<void> _saveSortPreference(ItemSort sort) {
    return ref
        .read(appPreferencesStoreProvider)
        .setString(_sortPreferenceKey, sort.key);
  }

  Future<void> _saveCustomOrder() {
    final order = _customOrderIds;
    if (order == null) return Future<void>.value();
    return ref
        .read(appPreferencesStoreProvider)
        .setString(_customOrderPreferenceKey, jsonEncode(order));
  }

  Future<void> _completeWithUnlinkedSheet() async {
    try {
      final detailState = ref.read(
        shoppingDetailControllerProvider(widget.listId),
      );
      final unchecked = detailState.items.where((i) => !i.checked).toList();
      if (unchecked.isNotEmpty) {
        if (!mounted) return;
        final choice = await showModalBottomSheet<UncheckedChoice>(
          context: context,
          isScrollControlled: true,
          builder: (_) =>
              ShoppingUncheckedItemsSheet(uncheckedCount: unchecked.length),
        );
        if (!mounted) return;
        switch (choice) {
          case UncheckedChoice.checkAll:
            for (final item in unchecked) {
              await ref
                  .read(
                    shoppingDetailControllerProvider(widget.listId).notifier,
                  )
                  .toggleItemChecked(item.id, ShoppingItemStatus.checked);
            }
          case UncheckedChoice.moveToNew:
            final newList = await ref
                .read(shoppingRepositoryProvider)
                .createList(
                  ShoppingListCreate(
                    name: '${detailState.list?.name ?? 'Shopping'} (continued)',
                  ),
                );
            for (final item in unchecked) {
              await ref
                  .read(
                    shoppingDetailControllerProvider(widget.listId).notifier,
                  )
                  .moveItemTo(item.id, newList.id);
            }
          case UncheckedChoice.ignore:
          case null:
            break;
        }
        if (!mounted) return;
      }

      final unlinked = await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .loadUnlinkedItems();
      if (!mounted) return;

      CompleteListRequest? request;
      if (unlinked.isNotEmpty) {
        final actions = await showModalBottomSheet<List<CompleteItemAction>>(
          context: context,
          isScrollControlled: true,
          builder: (_) => ShoppingUnlinkedItemsSheet(unlinkedItems: unlinked),
        );
        if (!mounted) return;
        if (actions != null && actions.isNotEmpty) {
          request = CompleteListRequest(itemActions: actions);
        }
      }

      final completed = await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .completeList(request: request);
      if (!mounted) return;

      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => ShoppingCompletionSummary(list: completed),
      );
      if (!mounted) return;

      if (completed.sourceTemplateId != null) {
        final newItems = await ref
            .read(shoppingDetailControllerProvider(widget.listId).notifier)
            .loadNewItems();
        if (!mounted) return;
        if (newItems.isNotEmpty) {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => ShoppingNewItemsSheet(
              listId: widget.listId,
              newItems: newItems,
            ),
          );
        }
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.shoppingListCompleteFailure)),
      );
    }
  }

  Future<void> _archive() async {
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .archive();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.shoppingListArchived)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.shoppingListArchiveFailure)),
      );
    }
  }

  Future<void> _saveAsTemplate() async {
    try {
      final template = await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .saveAsTemplate();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.shoppingListSaveTemplateSuccess(template.name),
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.shoppingListSaveTemplateFailure)),
      );
    }
  }

  Future<void> _openSyncNewItemsSheet() async {
    try {
      final newItems = await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .loadNewItems();
      if (!mounted) return;
      if (newItems.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.shoppingListSyncNoNewItems)));
        return;
      }
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) =>
            ShoppingNewItemsSheet(listId: widget.listId, newItems: newItems),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.shoppingListSyncFailure)),
      );
    }
  }

  Future<void> _share(_ShareFormat fmt) async {
    final detail = ref.read(shoppingDetailControllerProvider(widget.listId));
    final list = detail.list;
    if (list == null) return;
    final visible = detail.items
        .where((i) {
          if (_categoryFilter != null && i.category != _categoryFilter) {
            return false;
          }
          if (_storeFilter != null &&
              !i.stores.any((s) => s.id == _storeFilter)) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
    if (fmt == _ShareFormat.text) {
      await Share.share(_toText(list, visible), subject: list.name);
      return;
    }
    final ext = fmt == _ShareFormat.csv ? 'csv' : 'json';
    final mime = fmt == _ShareFormat.csv ? 'text/csv' : 'application/json';
    final body =
        fmt == _ShareFormat.csv ? _toCsv(list, visible) : _toJson(list, visible);
    final dir = await getTemporaryDirectory();
    final filename = '${_safeFileName(list.name)}.$ext';
    final file = File('${dir.path}/$filename');
    await file.writeAsString(body);
    await Share.shareXFiles(
      [XFile(file.path, mimeType: mime, name: filename)],
      subject: list.name,
    );
  }

  String _toText(ShoppingListOut list, List<ShoppingItemOut> items) {
    final b = StringBuffer('${list.name}\n');
    if (list.description.isNotEmpty) b.writeln(list.description);
    b.writeln('---');
    for (final i in items) {
      final mark = i.checked ? '[x]' : '[ ]';
      b.writeln('$mark ${i.name} ${i.quantity} ${i.unit}');
    }
    return b.toString();
  }

  String _toCsv(ShoppingListOut list, List<ShoppingItemOut> items) {
    final b = StringBuffer('checked,name,quantity,unit,notes\n');
    for (final i in items) {
      b.writeln(
        '${i.checked},${_escape(i.name)},${i.quantity},${_escape(i.unit)},${_escape(i.notes)}',
      );
    }
    return b.toString();
  }

  String _escape(String s) => '"${s.replaceAll('"', '""')}"';

  String _toJson(ShoppingListOut list, List<ShoppingItemOut> items) {
    return jsonEncode({
      'name': list.name,
      'description': list.description,
      'items': items
          .map((i) => {
                'checked': i.checked,
                'name': i.name,
                'quantity': i.quantity,
                'unit': i.unit,
                'notes': i.notes,
                'category': i.category,
                'stores': i.stores.map((s) => s.id).toList(),
              })
          .toList(),
    });
  }

  String _safeFileName(String s) =>
      s.trim().isEmpty ? 'shopping_list' : s.replaceAll(RegExp(r'[^A-Za-z0-9._-]+'), '_');

  void _showDeleteConfirm(String? name) {
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.shoppingListDeleteConfirmTitle(name ?? '')),
        content: Text(l10n.shoppingListDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.shoppingActionCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () async {
              Navigator.of(ctx).pop();
              await ref
                  .read(
                    shoppingDetailControllerProvider(widget.listId).notifier,
                  )
                  .deleteList();
              if (mounted) {
                ref.invalidate(shoppingListsControllerProvider);
                context.pop();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(l10n.shoppingListDeleted)));
              }
            },
            child: Text(l10n.shoppingActionDelete),
          ),
        ],
      ),
    );
  }

  Future<void> _onToggleItem(ShoppingItemOut item) async {
    final wasChecked = item.checked;
    if (wasChecked) {
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .toggleItemChecked(item.id, ShoppingItemStatus.pending);
      return;
    }
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) =>
          ShoppingToggleCaptureDialog(listId: widget.listId, item: item),
    );
    if (saved == null) {
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .toggleItemChecked(item.id, ShoppingItemStatus.pending);
    }
  }

  List<ShoppingItemOut> _filteredSorted(List<ShoppingItemOut> items) {
    final filtered = items
        .where((i) {
          if (_categoryFilter != null && i.category != _categoryFilter) {
            return false;
          }
          if (_storeFilter != null &&
              !i.stores.any((s) => s.id == _storeFilter)) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
    filtered.sort((a, b) {
      switch (_sort) {
        case ItemSort.nameAsc:
          return a.name.compareTo(b.name);
        case ItemSort.qtyAsc:
          return a.quantity.compareTo(b.quantity);
        case ItemSort.originAsc:
          return a.origin.compareTo(b.origin);
        case ItemSort.custom:
          if (_customOrderIds == null) return 0;
          final orderMap = {
            for (var i = 0; i < _customOrderIds!.length; i++)
              _customOrderIds![i]: i
          };
          final idxA = orderMap[a.id] ?? 999999;
          final idxB = orderMap[b.id] ?? 999999;
          return idxA.compareTo(idxB);
      }
    });
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(shoppingDetailControllerProvider(widget.listId));
    final controller = ref.read(
      shoppingDetailControllerProvider(widget.listId).notifier,
    );
    final storesState = ref.watch(shoppingStoresControllerProvider);

    if (state.status == ShoppingDetailStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(message: l10n.shoppingLoadingList),
        ),
      );
    }
    if (state.status == ShoppingDetailStatus.notFound) {
      return Scaffold(
        appBar: AppBar(leading: const BackButton()),
        body: SafeArea(
          child: ErrorView(message: l10n.shoppingListNotFound),
        ),
      );
    }
    if (state.status == ShoppingDetailStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.shoppingLoadFailure,
            onRetry: controller.retry,
            retryLabel: 'Retry',
          ),
        ),
      );
    }

    final isTemplateDerived = state.list?.sourceTemplateId != null;
    final isActive = state.list?.status == ShoppingListStatus.active;
    final isCompleted = state.list?.status == ShoppingListStatus.completed;
    final menuItems = <PopupMenuEntry<_DetailAction>>[
      if (isActive)
        PopupMenuItem(
          value: _DetailAction.complete,
          child: Text(l10n.shoppingCompleteListAction),
        ),
      if (isActive || isCompleted)
        PopupMenuItem(
          value: _DetailAction.archive,
          child: Text(l10n.shoppingArchiveAction),
        ),
      if (isActive)
        PopupMenuItem(
          value: _DetailAction.saveAsTemplate,
          child: Text(l10n.shoppingSaveAsTemplate),
        ),
      if (isTemplateDerived && (isActive || isCompleted))
        PopupMenuItem(
          value: _DetailAction.syncNewItems,
          child: Text(l10n.shoppingSyncToTemplate),
        ),
      PopupMenuItem(
        value: _DetailAction.share,
        child: Text(l10n.shoppingShareHeading),
      ),
      PopupMenuItem(
        value: _DetailAction.delete,
        child: Text(l10n.shoppingDeleteListAction),
      ),
    ];

    final visibleItems = _filteredSorted(state.items);

    return Scaffold(
      appBar: AppBar(
        title: Text(state.list?.name ?? l10n.shoppingListsTitle),
        actions: [
          ShoppingSSEIndicator(
            isSseConnected: state.isSseConnected,
            connectedUsers: state.connectedUsers,
          ),
          IconButton(
            icon: const Icon(Icons.directions_walk_outlined),
            tooltip: l10n.shoppingStartTripTooltip,
            onPressed: () =>
                context.push(Routes.shoppingListTrip_(id: widget.listId)),
          ),
          PopupMenuButton<_DetailAction>(
            itemBuilder: (_) => menuItems,
            onSelected: (action) {
              switch (action) {
                case _DetailAction.complete:
                  _completeWithUnlinkedSheet();
                case _DetailAction.archive:
                  _archive();
                case _DetailAction.saveAsTemplate:
                  _saveAsTemplate();
                case _DetailAction.syncNewItems:
                  _openSyncNewItemsSheet();
                case _DetailAction.share:
                  showModalBottomSheet<_ShareFormat>(
                    context: context,
                    builder: (_) => SafeArea(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: const Icon(Icons.text_snippet_outlined),
                            title: Text(l10n.shoppingShareText),
                            onTap: () {
                              Navigator.of(context).pop(_ShareFormat.text);
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.table_chart_outlined),
                            title: Text(l10n.shoppingShareCsv),
                            onTap: () {
                              Navigator.of(context).pop(_ShareFormat.csv);
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.data_object_outlined),
                            title: Text(l10n.shoppingShareJson),
                            onTap: () {
                              Navigator.of(context).pop(_ShareFormat.json);
                            },
                          ),
                        ],
                      ),
                    ),
                  ).then((fmt) {
                    if (fmt != null) _share(fmt);
                  });
                case _DetailAction.delete:
                  _showDeleteConfirm(state.list?.name);
              }
            },
          ),
        ],
      ),
      floatingActionButton: isActive
          ? FloatingActionButton(
              tooltip: l10n.shoppingAddItemTooltip,
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => ShoppingAddItemSheet(listId: widget.listId),
              ),
              child: const Icon(Icons.add),
            )
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.list != null) ShoppingBudgetBar(list: state.list!),
                _HeaderStrip(state: state),
                const _SeasonalBanner(),
                _ShopAtStoreButtons(
                  listId: widget.listId,
                  stores: storesState.stores,
                ),
                _FilterStrip(
                  category: _categoryFilter,
                  store: _storeFilter,
                  sort: _sort,
                  stores: storesState.stores,
                  categories: () {
                    final set = <String>{};
                    for (final i in state.items) {
                      set.add(i.category);
                    }
                    final list = set.toList()..sort();
                    return list;
                  }(),
                  onCategory: (v) => setState(() => _categoryFilter = v),
                  onStore: (v) => setState(() => _storeFilter = v),
                  onSort: (s) {
                    setState(() {
                      _sort = s;
                      _sortChanged = true;
                    });
                    _saveSortPreference(s);
                  },
                ),
                if (isActive) _InlineAddRow(listId: widget.listId),
                Expanded(
                  child: _buildItemList(context, visibleItems, colors, controller, state),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItemList(
    BuildContext context,
    List<ShoppingItemOut> items,
    HoomiColors colors,
    ShoppingDetailController controller,
    ShoppingDetailState state,
  ) {
    if (items.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return Center(
        child: EmptyStateView(
          icon: Icons.shopping_cart_outlined,
          title: l10n.shoppingListEmpty,
          subtitle: l10n.shoppingListEmptySubtitle,
        ),
      );
    }

    Widget buildItem(int i) {
      final item = items[i];
      return CheckboxListTile(
        key: ValueKey(item.id),
        value: item.checked,
        title: Text(item.name),
        subtitle: Text('${item.quantity} ${item.unit}'.trim()),
        onChanged: (_) => _onToggleItem(item),
        secondary: PopupMenuButton<String>(
          onSelected: (v) {
            if (v == 'delete') {
              controller.removeItem(item.id);
            } else if (v == 'edit') {
              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => ShoppingAddItemSheet(
                  listId: widget.listId,
                  existingItem: item,
                ),
              );
            } else if (v == 'move') {
              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => ShoppingMoveItemSheet(
                  currentListId: widget.listId,
                  itemId: item.id,
                ),
              );
            } else if (v == 'photo') {
              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) =>
                    ShoppingItemPhotoSheet(listId: widget.listId, item: item),
              );
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(value: 'edit', child: Text(AppLocalizations.of(context)!.shoppingItemMenuEdit)),
            PopupMenuItem(value: 'move', child: Text(AppLocalizations.of(context)!.shoppingItemMenuMove)),
            PopupMenuItem(value: 'photo', child: Text(AppLocalizations.of(context)!.shoppingItemMenuPhoto)),
            PopupMenuItem(value: 'delete', child: Text(AppLocalizations.of(context)!.shoppingItemMenuDelete)),
          ],
        ),
      );
    }

    if (_sort == ItemSort.custom) {
      final currentIds = state.items.map((item) => item.id).toList();
      final currentIdSet = currentIds.toSet();
      final reconciled = [
        ...?_customOrderIds?.where(currentIdSet.contains),
        ...currentIds.where((id) => !(_customOrderIds?.contains(id) ?? false)),
      ];
      _customOrderIds = reconciled;
      return ReorderableListView.builder(
        itemCount: items.length,
        onReorder: (int oldIndex, int newIndex) {
          setState(() {
            final originalNewIndex = newIndex;
            if (oldIndex < newIndex) newIndex -= 1;

            final oldId = items[oldIndex].id;
            _customOrderIds!.remove(oldId);

            if (originalNewIndex < items.length) {
              final targetId = items[originalNewIndex].id;
              final targetIndex = _customOrderIds!.indexOf(targetId);
              if (targetIndex == -1) {
                _customOrderIds!.add(oldId);
              } else {
                _customOrderIds!.insert(targetIndex, oldId);
              }
            } else {
              _customOrderIds!.add(oldId);
            }
            _customOrderChanged = true;
          });
          _saveCustomOrder();
        },
        itemBuilder: (_, i) => buildItem(i),
      );
    }

    return ListView.separated(
      itemCount: items.length,
      itemBuilder: (_, i) => buildItem(i),
      separatorBuilder: (_, _) =>
          Divider(height: 1, color: colors.hairlineSoft),
    );
  }
}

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

class _HeaderStrip extends StatelessWidget {
  const _HeaderStrip({required this.state});
  final ShoppingDetailState state;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final list = state.list;
    if (list == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (list.description.isNotEmpty)
            Text(
              list.description,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
                child: Text(
                  list.status.toJson(),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Text(
                AppLocalizations.of(context)!.shoppingHeaderCheckedCount(list.checkedCount, list.itemCount),
                style: textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SeasonalBanner extends ConsumerWidget {
  const _SeasonalBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(seasonalProvider(DateTime.now().month));
    final suggestions =
        async.value?.suggestions.take(3).toList() ?? const <SeasonalItem>[];
    if (suggestions.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(HoomiSpacing.md),
        ),
        child: Row(
          children: [
            const Icon(Icons.eco_outlined, size: 18),
            const SizedBox(width: HoomiSpacing.xs),
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.shoppingSeasonalInSeason(suggestions.map((s) => s.name).join(', ')),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShopAtStoreButtons extends ConsumerWidget {
  const _ShopAtStoreButtons({required this.listId, required this.stores});

  final String listId;
  final List<StoreOut> stores;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (stores.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final s in stores)
              Padding(
                padding: const EdgeInsets.only(right: HoomiSpacing.xs),
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.storefront_outlined, size: 16),
                  label: Text(AppLocalizations.of(context)!.shoppingShopAtStore(s.name)),
                  onPressed: () => context.push(
                    '${Routes.shoppingListTrip_(id: listId)}?storeId=${Uri.encodeComponent(s.id)}',
                  ),
                ),
              ),
          ],
        ),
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
  });

  final String? category;
  final String? store;
  final ItemSort sort;
  final List<StoreOut> stores;
  final List<String> categories;
  final ValueChanged<String?> onCategory;
  final ValueChanged<String?> onStore;
  final ValueChanged<ItemSort> onSort;

  static const _clearFilter = '__clear_filter__';

  Future<void> _pickCategory(BuildContext context, RenderBox anchor) async {
    final picked = await showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(
        Rect.fromPoints(
          anchor.localToGlobal(Offset.zero, ancestor: Overlay.of(context).context.findRenderObject()),
          anchor.localToGlobal(anchor.size.bottomRight(Offset.zero), ancestor: Overlay.of(context).context.findRenderObject()),
        ),
        Offset.zero & anchor.size,
      ),
      items: [
        PopupMenuItem(value: _clearFilter, child: Text(AppLocalizations.of(context)!.shoppingFilterAllCategories)),
        ...categories.map((c) => PopupMenuItem(value: c, child: Text(c))),
      ],
    );
    if (picked == null) return;
    onCategory(picked == _clearFilter ? null : picked);
  }

  Future<void> _pickStore(BuildContext context, RenderBox anchor) async {
    final picked = await showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(
        Rect.fromPoints(
          anchor.localToGlobal(Offset.zero, ancestor: Overlay.of(context).context.findRenderObject()),
          anchor.localToGlobal(anchor.size.bottomRight(Offset.zero), ancestor: Overlay.of(context).context.findRenderObject()),
        ),
        Offset.zero & anchor.size,
      ),
      items: [
        PopupMenuItem(value: _clearFilter, child: Text(AppLocalizations.of(context)!.shoppingFilterAllStores)),
        ...stores.map((s) => PopupMenuItem(value: s.id, child: Text(s.name))),
      ],
    );
    if (picked == null) return;
    onStore(picked == _clearFilter ? null : picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final categoryAnchor = GlobalKey();
    final storeAnchor = GlobalKey();
    final selectedStoreName = store == null
        ? null
        : stores.where((s) => s.id == store).map((s) => s.name).firstOrNull;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Builder(
              key: categoryAnchor,
              builder: (ctx) => ActionChip(
                label: Text(category ?? l10n.shoppingFilterAllCategories),
                avatar: category == null ? null : const Icon(Icons.check, size: 16),
                onPressed: categories.isEmpty
                    ? null
                    : () => _pickCategory(ctx, categoryAnchor.currentContext!.findRenderObject() as RenderBox),
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            Builder(
              key: storeAnchor,
              builder: (ctx) => ActionChip(
                label: Text(selectedStoreName ?? l10n.shoppingFilterAllStores),
                avatar: store == null ? null : const Icon(Icons.check, size: 16),
                onPressed: () => _pickStore(ctx, storeAnchor.currentContext!.findRenderObject() as RenderBox),
              ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            PopupMenuButton<ItemSort>(
              tooltip: l10n.shoppingFilterSort,
              icon: const Icon(Icons.sort, size: 18),
              onSelected: onSort,
              itemBuilder: (_) => [
                PopupMenuItem(value: ItemSort.nameAsc, child: Text(l10n.shoppingFilterSortName)),
                PopupMenuItem(value: ItemSort.qtyAsc, child: Text(l10n.shoppingFilterSortQty)),
                PopupMenuItem(value: ItemSort.originAsc, child: Text(l10n.shoppingFilterSortOrigin)),
                PopupMenuItem(value: ItemSort.custom, child: Text(l10n.shoppingFilterSortCustom)),
              ],
            ),
          ],
        ),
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

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    _controller.clear();
    await ref
        .read(shoppingDetailControllerProvider(widget.listId).notifier)
        .addItem(ShoppingItemCreate(name: name, quantity: 1, unit: 'pieces'));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                isDense: true,
                hintText: AppLocalizations.of(context)!.shoppingInlineAddHint,
              ),
              onSubmitted: (_) => _add(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _add,
            tooltip: AppLocalizations.of(context)!.shoppingInlineAddTooltip,
          ),
        ],
      ),
    );
  }
}
