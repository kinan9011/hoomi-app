import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../models/shopping_models.dart';
import '../ui/shopping_trip_screen.dart' show TripGroup, TripItem;
import 'shopping_lists_controller.dart' show ShoppingMutationStatus;
import 'shopping_repository.dart';
import 'shopping_sse_service.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ShoppingDetailStatus { initial, loading, loaded, notFound, failure }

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
  StoreOut? _tripStore;
  int _requestId = 0;

  List<TripGroup> get groups {
    if (state.items.isEmpty) return const <TripGroup>[];
    return _groupItems(state.items, _tripStore);
  }

  void setTripStore(StoreOut? store) {
    _tripStore = store;
  }

  List<TripGroup> _groupItems(List<ShoppingItemOut> items, StoreOut? store) {
    final aisleForCategory = <String, StoreAisle>{};
    final aisleNames = <int, String>{};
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
      for (final aisle in store.aisles) {
        aisleNames[aisle.position] = aisle.name;
      }
    }

    final here = <TripItem>[];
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
        aisleOrder: aisle?.position ?? 999,
      );

      if (store != null && !inStore) {
        elsewhere.add(tripItem);
        continue;
      }
      if (aisle == null) {
        otherItems.add(tripItem);
        continue;
      }
      here.add(tripItem);
      groups.putIfAbsent(aisle.position, () => []).add(tripItem);
    }

    final result =
        groups.entries
            .map(
              (entry) => TripGroup(
                aisleName: aisleNames[entry.key] ?? 'Aisle ${entry.key}',
                aisleOrder: entry.key,
                items: entry.value,
              ),
            )
            .toList(growable: true)
          ..sort((a, b) => a.aisleOrder.compareTo(b.aisleOrder));
    if (otherItems.isNotEmpty) {
      result.add(
        TripGroup(aisleName: 'Other items', aisleOrder: 999, items: otherItems),
      );
    }
    if (elsewhere.isNotEmpty) {
      result.add(
        TripGroup(
          aisleName: 'Not at this store',
          aisleOrder: 1000,
          items: elsewhere,
        ),
      );
    }
    return result;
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

  Future<void> addItem(ShoppingItemCreate request) async {
    if (state.itemMutationStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      itemMutationStatus: ShoppingMutationStatus.submitting,
      clearItemMutationError: true,
    );

    try {
      await _repository.addItem(
        state.listId,
        request,
        cancelToken: _cancelToken,
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != ShoppingDetailStatus.failure) {
        state = state.copyWith(
          itemMutationStatus: ShoppingMutationStatus.success,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingDetailController] addItem failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingDetailController] addItem failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: error,
      );
    }
  }

  Future<void> updateItem(String itemId, ShoppingItemUpdate request) async {
    if (state.itemMutationStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      itemMutationStatus: ShoppingMutationStatus.submitting,
      clearItemMutationError: true,
    );

    try {
      await _repository.updateItem(
        state.listId,
        itemId,
        request,
        cancelToken: _cancelToken,
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != ShoppingDetailStatus.failure) {
        state = state.copyWith(
          itemMutationStatus: ShoppingMutationStatus.success,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingDetailController] updateItem failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingDetailController] updateItem failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: error,
      );
    }
  }

  /// Optimistically updates the item status, then syncs with server.
  Future<void> toggleItemChecked(
    String itemId,
    ShoppingItemStatus newStatus, {
    int? actualQuantity,
    int? actualPrice,
  }) async {
    // Optimistic update — replace item in list immediately.
    final optimisticItems = state.items
        .map((item) {
          return item.id == itemId
              ? item.copyWith(checked: newStatus == ShoppingItemStatus.checked)
              : item;
        })
        .toList(growable: false);

    state = state.copyWith(
      items: optimisticItems,
      itemMutationStatus: ShoppingMutationStatus.submitting,
      clearItemMutationError: true,
    );

    try {
      await _repository.toggleItem(
        state.listId,
        itemId,
        actualQuantity: actualQuantity,
        actualPrice: actualPrice,
        cancelToken: _cancelToken,
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != ShoppingDetailStatus.failure) {
        state = state.copyWith(
          itemMutationStatus: ShoppingMutationStatus.success,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[ShoppingDetailController] toggleItemChecked failed',
      );
      // Revert optimistic update by reloading from server.
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ShoppingDetailController] toggleItemChecked failed',
      );
      // Revert optimistic update by reloading from server.
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: error,
      );
    }
  }

  Future<void> removeItem(String itemId) async {
    if (state.itemMutationStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      itemMutationStatus: ShoppingMutationStatus.submitting,
      clearItemMutationError: true,
    );

    try {
      await _repository.deleteItem(
        state.listId,
        itemId,
        cancelToken: _cancelToken,
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != ShoppingDetailStatus.failure) {
        state = state.copyWith(
          itemMutationStatus: ShoppingMutationStatus.success,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingDetailController] removeItem failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingDetailController] removeItem failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: error,
      );
    }
  }

  Future<void> uploadItemPhoto(
    String itemId,
    List<int> bytes,
    String filename,
  ) async {
    if (state.itemMutationStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      itemMutationStatus: ShoppingMutationStatus.submitting,
      clearItemMutationError: true,
    );

    try {
      await _repository.uploadItemPhoto(
        itemId,
        bytes,
        filename,
        cancelToken: _cancelToken,
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != ShoppingDetailStatus.failure) {
        state = state.copyWith(
          itemMutationStatus: ShoppingMutationStatus.success,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingDetailController] uploadItemPhoto failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ShoppingDetailController] uploadItemPhoto failed',
      );
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: error,
      );
    }
  }

  Future<void> deleteItemPhoto(String itemId) async {
    try {
      await _repository.deleteItemPhoto(itemId, cancelToken: _cancelToken);
      await _loadDetail(refreshing: true);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingDetailController] deleteItemPhoto failed');
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ShoppingDetailController] deleteItemPhoto failed',
      );
    }
  }

  // ─── Toggle with Actuals (divergence #8) ──────────────────────────────────────

  Future<void> toggleItemCheckedWithActuals(
    String itemId,
    ShoppingItemStatus newStatus, {
    int? actualQuantity,
    int? actualPrice,
  }) async {
    final optimisticItems = state.items
        .map((item) {
          return item.id == itemId
              ? item.copyWith(checked: newStatus == ShoppingItemStatus.checked)
              : item;
        })
        .toList(growable: false);

    state = state.copyWith(
      items: optimisticItems,
      itemMutationStatus: ShoppingMutationStatus.submitting,
      clearItemMutationError: true,
    );

    try {
      await _repository.toggleItem(
        state.listId,
        itemId,
        actualQuantity: actualQuantity,
        actualPrice: actualPrice,
        cancelToken: _cancelToken,
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != ShoppingDetailStatus.failure) {
        state = state.copyWith(
          itemMutationStatus: ShoppingMutationStatus.success,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingDetailController] toggleActuals failed');
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ShoppingDetailController] toggleActuals failed',
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: error,
      );
    }
  }

  // ─── Move Item ────────────────────────────────────────────────────────────────

  Future<void> moveItemTo(String itemId, String targetListId) async {
    if (state.itemMutationStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      itemMutationStatus: ShoppingMutationStatus.submitting,
      clearItemMutationError: true,
    );

    try {
      await _repository.moveItem(
        itemId,
        targetListId,
        cancelToken: _cancelToken,
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingDetailController] moveItemTo failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingDetailController] moveItemTo failed');
      state = state.copyWith(
        itemMutationStatus: ShoppingMutationStatus.failure,
        itemMutationError: error,
      );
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

  Future<void> syncNewItems(List<String> itemIds) async {
    await _repository.syncItems(
      state.listId,
      itemIds,
      cancelToken: _cancelToken,
    );
    await _loadDetail(refreshing: true);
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

  // ─── Archive / Save as Template ──────────────────────────────────────────────

  Future<void> archive() async {
    await _repository.archiveList(state.listId, cancelToken: _cancelToken);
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

  void clearItemMutationFeedback() {
    state = state.copyWith(
      itemMutationStatus: ShoppingMutationStatus.idle,
      clearItemMutationError: true,
    );
  }

  // ─── Delete List ──────────────────────────────────────────────────────────────

  Future<void> deleteList() async {
    if (state.deleteStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      deleteStatus: ShoppingMutationStatus.submitting,
      clearDeleteError: true,
    );

    try {
      await _repository.deleteList(state.listId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.success,
        clearList: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingDetailController] deleteList failed');
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.failure,
        deleteError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingDetailController] deleteList failed');
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.failure,
        deleteError: error,
      );
    }
  }

  void clearDeleteFeedback() {
    state = state.copyWith(
      deleteStatus: ShoppingMutationStatus.idle,
      clearDeleteError: true,
    );
  }

  // ─── SSE Handler ─────────────────────────────────────────────────────────────

  // ignore: library_private_types_in_public_api
  void _onSseEvent(ShoppingSSEEvent event) {
    // Only treat the handshake connectionCount as proof of a live stream.
    // Counting every event would mask disconnects — the indicator would stay
    // "live" forever even after the underlying stream has died.
    if (event.type == ShoppingSSEEventType.connectionCount) {
      state = state.copyWith(isSseConnected: true);
    }

    switch (event.type) {
      case ShoppingSSEEventType.itemAdded:
      case ShoppingSSEEventType.itemUpdated:
      case ShoppingSSEEventType.itemToggled:
      case ShoppingSSEEventType.listCompleted:
      case ShoppingSSEEventType.listUpdated:
        _loadDetail(refreshing: true);
      case ShoppingSSEEventType.connectionCount:
        final count = event.count;
        if (count != null && count > 0) {
          state = state.copyWith(connectedUsers: count);
        }
      case ShoppingSSEEventType.connectionLost:
        state = state.copyWith(isSseConnected: false);
      case ShoppingSSEEventType.memberJoined:
        break;
    }
  }

  // ─── Private helpers ─────────────────────────────────────────────────────────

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
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId || !mounted) return;
      printError(e, null, '[ShoppingDetailController] _loadDetail failed');
      state = state.copyWith(
        status: state.list == null
            ? ShoppingDetailStatus.failure
            : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (requestId != _requestId || !mounted) return;
      printError(error, null, '[ShoppingDetailController] _loadDetail failed');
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
