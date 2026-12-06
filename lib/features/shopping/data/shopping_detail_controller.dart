import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../models/shopping_models.dart';
import 'shopping_lists_controller.dart' show ShoppingMutationStatus;
import 'shopping_repository.dart';
import 'shopping_sse_service.dart';
import 'shopping_trip_groups.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ShoppingDetailStatus { initial, loading, loaded, notFound, failure }

/// Outcome of [ShoppingDetailController.restoreItem].
enum ShoppingItemRestore { failed, restored, restoredWithoutPhoto }

// ─── State ────────────────────────────────────────────────────────────────────

class ShoppingDetailState {
  const ShoppingDetailState({
    required this.listId,
    required this.status,
    this.list,
    required this.items,
    required this.isRefreshing,
    this.error,
    required this.isSseConnected,
    required this.connectedUsers,
    required this.itemMutationStatus,
    this.itemMutationError,
    required this.deleteStatus,
    this.deleteError,
  });

  const ShoppingDetailState.initial(this.listId)
    : status = ShoppingDetailStatus.initial,
      list = null,
      items = const <ShoppingItemOut>[],
      isRefreshing = false,
      error = null,
      isSseConnected = false,
      connectedUsers = 1,
      itemMutationStatus = ShoppingMutationStatus.idle,
      itemMutationError = null,
      deleteStatus = ShoppingMutationStatus.idle,
      deleteError = null;

  final String listId;
  final ShoppingDetailStatus status;
  final ShoppingListOut? list;
  final List<ShoppingItemOut> items;
  final bool isRefreshing;
  final Object? error;
  final bool isSseConnected;
  final int connectedUsers;
  final ShoppingMutationStatus itemMutationStatus;
  final Object? itemMutationError;
  final ShoppingMutationStatus deleteStatus;
  final Object? deleteError;

  ShoppingDetailState copyWith({
    ShoppingDetailStatus? status,
    ShoppingListOut? list,
    bool clearList = false,
    List<ShoppingItemOut>? items,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    bool? isSseConnected,
    int? connectedUsers,
    ShoppingMutationStatus? itemMutationStatus,
    Object? itemMutationError,
    bool clearItemMutationError = false,
    ShoppingMutationStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
  }) {
    return ShoppingDetailState(
      listId: listId,
      status: status ?? this.status,
      list: clearList ? null : (list ?? this.list),
      items: items ?? this.items,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      isSseConnected: isSseConnected ?? this.isSseConnected,
      connectedUsers: connectedUsers ?? this.connectedUsers,
      itemMutationStatus: itemMutationStatus ?? this.itemMutationStatus,
      itemMutationError: clearItemMutationError
          ? null
          : (itemMutationError ?? this.itemMutationError),
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final shoppingDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<ShoppingDetailController, ShoppingDetailState, String>((
      ref,
      listId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = ShoppingDetailController(
        listId: listId,
        repository: ref.read(shoppingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      // Subscribe to SSE events — re-fetch on mutations.
      ref.listen<AsyncValue<ShoppingSSEEvent>>(shoppingSSEProvider(listId), (
        _,
        next,
      ) {
        next.whenData(controller._onSseEvent);
      });

      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ShoppingDetailController extends StateNotifier<ShoppingDetailState> {
  ShoppingDetailController({
    required String listId,
    required ShoppingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(ShoppingDetailState.initial(listId));

  final ShoppingRepository _repository;
  final CancelToken _cancelToken;
  final Set<String> _busyItemIds = <String>{};
  StoreOut? _tripStore;

  /// Photo bytes of deleted items, keyed by the old item id, for Undo.
  final Map<String, List<int>> _deletedPhotos = <String, List<int>>{};
  int _requestId = 0;
  bool _sseWasLost = false;

  List<TripGroup> get groups {
    if (state.items.isEmpty) return const <TripGroup>[];
    return _groupItems(state.items, _tripStore);
  }

  void setTripStore(StoreOut? store) {
    _tripStore = store;
  }

  List<TripGroup> _groupItems(List<ShoppingItemOut> items, StoreOut? store) {
    final aisleForCategory = <String, StoreAisle>{};
    if (store != null) {
      final aislesById = <String, StoreAisle>{
        for (final aisle in store.aisles)
          if (aisle.id != null) aisle.id!: aisle,
      };
      for (final entry in store.aisleCategoryMap.entries) {
        final aisle = aislesById[entry.key];
        if (aisle == null) continue;
        for (final categoryId in entry.value) {
          aisleForCategory[categoryId] = aisle;
        }
      }
    }

    final aisles = <int, StoreAisle>{};
    final groups = <int, List<TripItem>>{};
    final elsewhere = <TripItem>[];
    final otherItems = <TripItem>[];

    for (final item in items) {
      final inStore = store == null
          ? false
          : item.stores.any((s) => s.id == store.id);
      // ponytail: trip partitions = (here grouped, elsewhere, other).
      final categoryId =
          item.foodItem?.categoryId ?? item.suppliesItem?.categoryId;
      final aisle = categoryId == null ? null : aisleForCategory[categoryId];

      final tripItem = TripItem(
        id: item.id,
        name: item.name,
        quantity: item.quantity,
        unit: item.unit,
        checked: item.checked,
      );

      if (store != null && !inStore) {
        elsewhere.add(tripItem);
        continue;
      }
      if (aisle == null) {
        otherItems.add(tripItem);
        continue;
      }
      aisles[aisle.position] = aisle;
      groups.putIfAbsent(aisle.position, () => []).add(tripItem);
    }

    final positions = groups.keys.toList()..sort();
    return [
      for (final position in positions)
        TripGroup.aisle(
          aislePosition: position,
          aisleName: aisles[position]!.name,
          items: groups[position]!,
        ),
      if (otherItems.isNotEmpty) TripGroup.other(otherItems),
      if (elsewhere.isNotEmpty) TripGroup.notAtStore(elsewhere),
    ];
  }

  // ─── Load / Refresh / Retry ──────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.list == null ? ShoppingDetailStatus.loading : state.status,
      clearError: true,
    );
    await _loadDetail(refreshing: false);
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _loadDetail(refreshing: true);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  // ─── Item Mutations ───────────────────────────────────────────────────────────
  //
  // Item mutations report their outcome as a `bool` (and through
  // [ShoppingDetailState.itemMutationStatus]) instead of throwing, so
  // fire-and-forget callers such as the dashboard widget never leak an
  // unhandled async error. List-level operations further down (complete,
  // archive, save as template, sync, edit list) throw and are wrapped by
  // their callers.

  /// True while a mutation for [itemId] is in flight. A second mutation for
  /// the same item is refused (returns `false`) instead of racing the first.
  bool isItemBusy(String itemId) => _busyItemIds.contains(itemId);

  Future<bool> addItem(ShoppingItemCreate request) {
    return _mutate('addItem', () async {
      final created = await _repository.addItem(
        state.listId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      if (created.id.isNotEmpty) {
        state = state.copyWith(items: [...state.items, created]);
      }
    });
  }

  /// Sends a full update. The backend `PUT` replaces every column, so build
  /// [request] with [shoppingItemUpdateFrom] to keep fields you don't edit.
  Future<bool> updateItem(String itemId, ShoppingItemUpdate request) {
    return _mutate('updateItem', itemId: itemId, () async {
      final updated = await _repository.updateItem(
        state.listId,
        itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      _replaceItem(updated);
    });
  }

  /// Optimistically moves the item to [newStatus], then syncs with the server.
  ///
  /// The backend endpoint is a blind toggle, so the call is skipped when the
  /// item is already in [newStatus] (a stale tap or a remote change that
  /// arrived over SSE) — otherwise it would flip the item back. When the item
  /// is already checked and actuals are given they are saved with an update.
  Future<bool> toggleItemChecked(
    String itemId,
    ShoppingItemStatus newStatus, {
    int? actualQuantity,
    int? actualPrice,
  }) async {
    final checked = newStatus == ShoppingItemStatus.checked;
    final current = _itemById(itemId);
    if (current != null && current.checked == checked) {
      final hasActuals = actualQuantity != null || actualPrice != null;
      if (!checked || !hasActuals) return true;
      return updateItem(
        itemId,
        shoppingItemUpdateFrom(current).copyWith(
          actualQuantity: actualQuantity ?? current.actualQuantity,
          actualPrice: actualPrice ?? current.actualPrice,
        ),
      );
    }

    return _mutate(
      'toggleItemChecked',
      itemId: itemId,
      () async {
        if (current != null) _replaceItem(current.copyWith(checked: checked));
        final updated = await _repository.toggleItem(
          state.listId,
          itemId,
          checked: checked,
          actualQuantity: checked ? actualQuantity : null,
          actualPrice: checked ? actualPrice : null,
          cancelToken: _cancelToken,
        );
        if (!mounted) return;
        if (updated.id == itemId) _replaceItem(updated);
      },
      rollback: () {
        if (current != null) _replaceItem(current);
      },
    );
  }

  /// Checks every listed item that is still unchecked with a single reload at
  /// the end (instead of one full reload per item).
  Future<bool> checkItems(Iterable<String> itemIds) {
    final targets = itemIds.toSet();
    final pending = state.items
        .where((item) => targets.contains(item.id) && !item.checked)
        .toList(growable: false);
    if (pending.isEmpty) return Future.value(true);

    return _mutate(
      'checkItems',
      () async {
        state = state.copyWith(
          items: [
            for (final item in state.items)
              targets.contains(item.id) ? item.copyWith(checked: true) : item,
          ],
        );
        for (final item in pending) {
          await _repository.toggleItem(
            state.listId,
            item.id,
            checked: true,
            cancelToken: _cancelToken,
          );
        }
      },
      rollback: () {
        final originals = {for (final item in pending) item.id: item};
        state = state.copyWith(
          items: [for (final item in state.items) originals[item.id] ?? item],
        );
      },
    );
  }

  /// Optimistically removes the item; it is restored if the call fails.
  ///
  /// A photo is downloaded first (best effort) so [restoreItem] can put it
  /// back: the server deletes the file together with the item.
  Future<bool> removeItem(String itemId) {
    final index = state.items.indexWhere((item) => item.id == itemId);
    final removed = index < 0 ? null : state.items[index];
    return _mutate(
      'removeItem',
      itemId: itemId,
      () async {
        _dropItem(itemId);
        if (removed != null && removed.photoPath.isNotEmpty) {
          await _keepPhotoOf(removed);
        }
        await _repository.deleteItem(
          state.listId,
          itemId,
          cancelToken: _cancelToken,
        );
      },
      rollback: () {
        _deletedPhotos.remove(itemId);
        _reinsertItem(removed, index);
      },
    );
  }

  /// Re-creates a deleted item (the "Undo" of [removeItem]). The server
  /// assigns a new id; the checked state, recorded actuals and the photo
  /// kept by [removeItem] are restored. A photo that cannot be put back
  /// does not fail the restore ([ShoppingItemRestore.restoredWithoutPhoto]).
  Future<ShoppingItemRestore> restoreItem(ShoppingItemOut item) async {
    var photoRestored = item.photoPath.isEmpty;
    final ok = await _mutate('restoreItem', () async {
      final created = await _repository.addItem(
        state.listId,
        ShoppingItemCreate(
          name: item.name,
          quantity: item.quantity,
          unit: item.unit,
          notes: item.notes,
          category: item.category,
          foodItemId: item.foodItem?.id,
          suppliesItemId: item.suppliesItem?.id,
          storeIds: [for (final store in item.stores) store.id],
          estimatedPrice: item.estimatedPrice,
        ),
        cancelToken: _cancelToken,
      );
      if (created.id.isEmpty) return;
      if (item.checked) {
        await _repository.toggleItem(
          state.listId,
          created.id,
          checked: true,
          actualQuantity: item.actualQuantity,
          actualPrice: item.actualPrice > 0 ? item.actualPrice : null,
          cancelToken: _cancelToken,
        );
      }
      final photo = _deletedPhotos.remove(item.id);
      if (photo != null) {
        photoRestored = await _reuploadPhoto(created.id, photo, item);
      }
    });
    if (!ok) return ShoppingItemRestore.failed;
    return photoRestored
        ? ShoppingItemRestore.restored
        : ShoppingItemRestore.restoredWithoutPhoto;
  }

  Future<bool> uploadItemPhoto(
    String itemId,
    List<int> bytes,
    String filename,
  ) {
    return _mutate('uploadItemPhoto', itemId: itemId, () async {
      final updated = await _repository.uploadItemPhoto(
        itemId,
        bytes,
        filename,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      if (updated.id == itemId) _replaceItem(updated);
    });
  }

  Future<bool> deleteItemPhoto(String itemId) {
    return _mutate('deleteItemPhoto', itemId: itemId, () async {
      final updated = await _repository.deleteItemPhoto(
        itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      if (updated.id == itemId) _replaceItem(updated);
    });
  }

  // ─── Move Item ────────────────────────────────────────────────────────────────

  Future<bool> moveItemTo(String itemId, String targetListId) {
    final index = state.items.indexWhere((item) => item.id == itemId);
    final moved = index < 0 ? null : state.items[index];
    return _mutate('moveItemTo', itemId: itemId, () async {
      _dropItem(itemId);
      await _repository.moveItem(
        itemId,
        targetListId,
        cancelToken: _cancelToken,
      );
    }, rollback: () => _reinsertItem(moved, index));
  }

  /// Creates a new active list named [name] and moves [itemIds] into it.
  /// Throws when the list cannot be created or an item cannot be moved; the
  /// detail is reloaded either way so the screen shows what really moved.
  Future<ShoppingListOut> moveItemsToNewList(
    Iterable<String> itemIds,
    String name,
  ) async {
    try {
      final created = await _repository.createList(
        ShoppingListCreate(
          name: name,
          defaultCategory: state.list?.defaultCategory ?? '',
        ),
        cancelToken: _cancelToken,
      );
      for (final itemId in itemIds) {
        await _repository.moveItem(
          itemId,
          created.id,
          cancelToken: _cancelToken,
        );
      }
      return created;
    } finally {
      await _loadDetail(refreshing: true);
    }
  }

  // ─── Unlinked / New / Sync Items ──────────────────────────────────────────────

  Future<List<ShoppingItemOut>> loadUnlinkedItems() async {
    return _repository.fetchUnlinkedItems(
      state.listId,
      cancelToken: _cancelToken,
    );
  }

  Future<List<ShoppingItemOut>> loadNewItems() async {
    return _repository.fetchNewItems(state.listId, cancelToken: _cancelToken);
  }

  Future<SyncItemsResult> syncNewItems(List<String> itemIds) async {
    final result = await _repository.syncItems(
      state.listId,
      itemIds,
      cancelToken: _cancelToken,
    );
    await _loadDetail(refreshing: true);
    return result;
  }

  // ─── Complete List (returns the updated list) ─────────────────────────────────

  Future<ShoppingListOut> completeList({CompleteListRequest? request}) async {
    final result = await _repository.completeList(
      state.listId,
      request: request,
      cancelToken: _cancelToken,
    );
    await _loadDetail(refreshing: true);
    return result;
  }

  // ─── Archive / Save as Template / Edit ───────────────────────────────────────

  Future<void> archive() async {
    await _repository.archiveList(state.listId, cancelToken: _cancelToken);
    await _loadDetail(refreshing: true);
  }

  Future<void> unarchive() async {
    await _repository.unarchiveList(state.listId, cancelToken: _cancelToken);
    await _loadDetail(refreshing: true);
  }

  Future<ShoppingListOut> saveAsTemplate() async {
    final result = await _repository.saveAsTemplate(
      state.listId,
      cancelToken: _cancelToken,
    );
    await _loadDetail(refreshing: true);
    return result;
  }

  /// Renames the list and/or changes its description and budget. The backend
  /// `PUT` replaces every column, so the default category is echoed back.
  /// [storeId] / [color]: null keeps the current value, `''` clears it.
  Future<ShoppingListOut> updateList({
    required String name,
    required String description,
    required int budget,
    String? storeId,
    String? color,
  }) async {
    final updated = await _repository.updateList(
      state.listId,
      ShoppingListUpdate(
        name: name,
        description: description,
        defaultCategory: state.list?.defaultCategory ?? '',
        budget: budget,
        storeId: storeId,
        color: color,
      ),
      cancelToken: _cancelToken,
    );
    if (mounted) state = state.copyWith(list: updated);
    return updated;
  }

  void clearItemMutationFeedback() {
    state = state.copyWith(
      itemMutationStatus: ShoppingMutationStatus.idle,
      clearItemMutationError: true,
    );
  }

  // ─── Delete List ──────────────────────────────────────────────────────────────

  /// Returns `true` once the list is gone on the server.
  Future<bool> deleteList() async {
    if (state.deleteStatus == ShoppingMutationStatus.submitting) return false;
    state = state.copyWith(
      deleteStatus: ShoppingMutationStatus.submitting,
      clearDeleteError: true,
    );

    try {
      await _repository.deleteList(state.listId, cancelToken: _cancelToken);
      if (!mounted) return true;
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.success,
        clearList: true,
      );
      return true;
    } catch (error, stack) {
      if (_isCancel(error) || !mounted) return false;
      printError(error, stack, '[ShoppingDetailController] deleteList failed');
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.failure,
        deleteError: error,
      );
      return false;
    }
  }

  void clearDeleteFeedback() {
    state = state.copyWith(
      deleteStatus: ShoppingMutationStatus.idle,
      clearDeleteError: true,
    );
  }

  // ─── SSE Handler ─────────────────────────────────────────────────────────────

  void _onSseEvent(ShoppingSSEEvent event) {
    if (!mounted) return;
    switch (event.type) {
      case ShoppingSSEEventType.itemAdded:
      case ShoppingSSEEventType.itemUpdated:
      case ShoppingSSEEventType.itemToggled:
      case ShoppingSSEEventType.listCompleted:
      case ShoppingSSEEventType.listUpdated:
        unawaited(_loadDetail(refreshing: true));
      case ShoppingSSEEventType.connectionCount:
        // Only the handshake connectionCount proves a live stream. Counting
        // every event would mask disconnects — the indicator would stay
        // "live" forever even after the underlying stream has died.
        final count = event.count;
        state = state.copyWith(
          isSseConnected: true,
          connectedUsers: count != null && count > 0 ? count : null,
        );
        // Events sent while the stream was down are lost; resync once.
        if (_sseWasLost) {
          _sseWasLost = false;
          unawaited(_loadDetail(refreshing: true));
        }
      case ShoppingSSEEventType.connectionLost:
        _sseWasLost = true;
        state = state.copyWith(isSseConnected: false);
      case ShoppingSSEEventType.memberJoined:
        break;
    }
  }

  // ─── Private helpers ─────────────────────────────────────────────────────────

  /// Runs one item mutation: marks it submitting, runs [action], reloads the
  /// detail and reports success. On failure [rollback] undoes the optimistic
  /// change before the server state is re-fetched.
  Future<bool> _mutate(
    String label,
    Future<void> Function() action, {
    String? itemId,
    void Function()? rollback,
  }) async {
    if (itemId != null && !_busyItemIds.add(itemId)) return false;
    state = state.copyWith(
      itemMutationStatus: ShoppingMutationStatus.submitting,
      clearItemMutationError: true,
    );
    try {
      await action();
      if (!mounted) return true;
      await _loadDetail(refreshing: true);
      if (!mounted) return true;
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.success,
      );
      return true;
    } catch (error, stack) {
      if (_isCancel(error) || !mounted) return false;
      printError(error, stack, '[ShoppingDetailController] $label failed');
      rollback?.call();
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: error,
      );
      unawaited(_loadDetail(refreshing: true));
      return false;
    } finally {
      if (itemId != null) _busyItemIds.remove(itemId);
    }
  }

  Future<void> _keepPhotoOf(ShoppingItemOut item) async {
    try {
      final bytes = await _repository.fetchItemPhotoBytes(
        item.id,
        cancelToken: _cancelToken,
      );
      if (bytes.isNotEmpty) _deletedPhotos[item.id] = bytes;
    } catch (error, stack) {
      if (_isCancel(error)) rethrow;
      printError(
        error,
        stack,
        '[ShoppingDetailController] photo backup failed',
      );
    }
  }

  Future<bool> _reuploadPhoto(
    String itemId,
    List<int> bytes,
    ShoppingItemOut original,
  ) async {
    final name = original.photoPath.split('/').last;
    try {
      await _repository.uploadItemPhoto(
        itemId,
        bytes,
        name.contains('.') ? name : 'photo.jpg',
        cancelToken: _cancelToken,
      );
      return true;
    } catch (error, stack) {
      if (_isCancel(error)) rethrow;
      printError(
        error,
        stack,
        '[ShoppingDetailController] photo restore failed',
      );
      return false;
    }
  }

  static bool _isCancel(Object error) =>
      error is DioException && error.type == DioExceptionType.cancel;

  ShoppingItemOut? _itemById(String itemId) {
    for (final item in state.items) {
      if (item.id == itemId) return item;
    }
    return null;
  }

  void _replaceItem(ShoppingItemOut updated) {
    state = state.copyWith(
      items: [
        for (final item in state.items) item.id == updated.id ? updated : item,
      ],
    );
  }

  void _dropItem(String itemId) {
    state = state.copyWith(
      items: state.items.where((item) => item.id != itemId).toList(),
    );
  }

  void _reinsertItem(ShoppingItemOut? item, int index) {
    if (item == null || state.items.any((i) => i.id == item.id)) return;
    final items = [...state.items];
    items.insert(index.clamp(0, items.length), item);
    state = state.copyWith(items: items);
  }

  Future<void> _loadDetail({required bool refreshing}) async {
    final requestId = ++_requestId;
    try {
      final list = await _repository.fetchList(
        state.listId,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId || !mounted) return;
      final items = await _repository.fetchItems(
        state.listId,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId || !mounted) return;
      state = state.copyWith(
        status: ShoppingDetailStatus.loaded,
        list: list,
        items: items,
        isRefreshing: false,
        clearError: true,
      );
    } on NotFoundException catch (e) {
      if (requestId != _requestId || !mounted) return;
      printError(e, null, '[ShoppingDetailController] _loadDetail not found');
      state = state.copyWith(
        status: ShoppingDetailStatus.notFound,
        isRefreshing: false,
        error: e,
      );
    } catch (error, stack) {
      if (_isCancel(error)) return;
      if (requestId != _requestId || !mounted) return;
      printError(error, stack, '[ShoppingDetailController] _loadDetail failed');
      // With data on screen the status stays `loaded`; the screen shows a
      // "showing saved data" banner while [ShoppingDetailState.error] is set.
      state = state.copyWith(
        status: state.list == null
            ? ShoppingDetailStatus.failure
            : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }
}

/// A full [ShoppingItemUpdate] carrying every current value of [item].
///
/// The backend `PUT /items/{id}` replaces every column: a field sent as
/// `null` is stored as zero / cleared (it wiped `actualPrice`, the pantry
/// link and `actualQuantity`). Start from this and `copyWith` the edits.
ShoppingItemUpdate shoppingItemUpdateFrom(ShoppingItemOut item) {
  return ShoppingItemUpdate(
    name: item.name,
    quantity: item.quantity,
    unit: item.unit,
    notes: item.notes,
    category: item.category,
    foodItemId: item.foodItem?.id,
    suppliesItemId: item.suppliesItem?.id,
    storeIds: [for (final store in item.stores) store.id],
    estimatedPrice: item.estimatedPrice,
    actualPrice: item.actualPrice,
    actualQuantity: item.actualQuantity,
  );
}
