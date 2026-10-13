import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/shopping_models.dart';
import 'shopping_repository.dart';

// ─── Status Enums ─────────────────────────────────────────────────────────────

enum ShoppingListsStatus { initial, loading, loaded, empty, failure }

enum ShoppingMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ShoppingListsState {
  const ShoppingListsState({
    required this.query,
    required this.items,
    required this.status,
    required this.isRefreshing,
    this.error,
    this.search,
    this.createStatus = ShoppingMutationStatus.idle,
    this.createError,
    this.completeStatus = ShoppingMutationStatus.idle,
    this.completeError,
    this.archiveStatus = ShoppingMutationStatus.idle,
    this.archiveError,
    this.deleteStatus = ShoppingMutationStatus.idle,
    this.deleteError,
  });

  const ShoppingListsState.initial()
    : query = const ShoppingListQuery(),
      items = const <ShoppingListOut>[],
      status = ShoppingListsStatus.initial,
      isRefreshing = false,
      error = null,
      search = null,
      createStatus = ShoppingMutationStatus.idle,
      createError = null,
      completeStatus = ShoppingMutationStatus.idle,
      completeError = null,
      archiveStatus = ShoppingMutationStatus.idle,
      archiveError = null,
      deleteStatus = ShoppingMutationStatus.idle,
      deleteError = null;

  final ShoppingListQuery query;
  final List<ShoppingListOut> items;
  final ShoppingListsStatus status;
  final bool isRefreshing;
  final Object? error;
  final String? search;
  final ShoppingMutationStatus createStatus;
  final Object? createError;
  final ShoppingMutationStatus completeStatus;
  final Object? completeError;
  final ShoppingMutationStatus archiveStatus;
  final Object? archiveError;
  final ShoppingMutationStatus deleteStatus;
  final Object? deleteError;

  ShoppingListsState copyWith({
    ShoppingListQuery? query,
    List<ShoppingListOut>? items,
    ShoppingListsStatus? status,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    String? search,
    bool clearSearch = false,
    ShoppingMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    ShoppingMutationStatus? completeStatus,
    Object? completeError,
    bool clearCompleteError = false,
    ShoppingMutationStatus? archiveStatus,
    Object? archiveError,
    bool clearArchiveError = false,
    ShoppingMutationStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
  }) {
    return ShoppingListsState(
      query: query ?? this.query,
      items: items ?? this.items,
      status: status ?? this.status,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      search: clearSearch ? null : (search ?? this.search),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
      completeStatus: completeStatus ?? this.completeStatus,
      completeError: clearCompleteError
          ? null
          : (completeError ?? this.completeError),
      archiveStatus: archiveStatus ?? this.archiveStatus,
      archiveError: clearArchiveError
          ? null
          : (archiveError ?? this.archiveError),
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final shoppingListsControllerProvider =
    StateNotifierProvider<ShoppingListsController, ShoppingListsState>((ref) {
      // Rebuild on collection switch: the previous group's lists must not
      // stay on screen (this provider is not autoDispose).
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = ShoppingListsController(
        repository: ref.read(shoppingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      // A remote change refreshes in place. Rebuilding the provider instead
      // would drop the active filter and any in-flight mutation status (the
      // create sheet waits on `createStatus` to close).
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(shoppingMutated: (_) => controller.refresh());
        });
      });

      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ShoppingListsController extends StateNotifier<ShoppingListsState> {
  ShoppingListsController({
    required ShoppingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ShoppingListsState.initial());

  final ShoppingRepository _repository;
  final CancelToken _cancelToken;
  Timer? _searchDebounce;
  int _requestId = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> load() async {
    await _loadPage(
      query: state.query,
      showLoadingState: true,
      refreshing: false,
    );
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);

    try {
      await _loadPage(
        query: state.query,
        showLoadingState: state.items.isEmpty,
        refreshing: true,
      );
    } finally {
      if (mounted) state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> retry() => load();

  Future<void> applySearch({String? search, bool? isTemplate}) {
    final next = state.query.copyWith(isTemplate: isTemplate);
    state = state.copyWith(query: next, search: search);
    return _loadPage(query: next, showLoadingState: true, refreshing: false);
  }

  Future<void> clearFilters() {
    state = state.copyWith(clearSearch: true);
    return _applyQuery(const ShoppingListQuery());
  }

  /// Returns the created list, or `null` when the request failed or another
  /// create was already in flight.
  Future<ShoppingListOut?> createList(ShoppingListCreate request) async {
    if (state.createStatus == ShoppingMutationStatus.submitting) return null;
    state = state.copyWith(
      createStatus: ShoppingMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      final created = await _repository.createList(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return created;
      state = state.copyWith(createStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query);
      return created;
    } catch (error) {
      if (!mounted || _isCancel(error)) return null;
      printError(error, null, '[ShoppingListsController] createList failed');
      state = state.copyWith(
        createStatus: ShoppingMutationStatus.failure,
        createError: error,
      );
    }
    return null;
  }

  /// Copies [templateId] (items included) into a new list. The backend names
  /// the copy "template — date" and drops the budget; any non-null
  /// override is applied with a follow-up update. Returns the new list, or
  /// `null` on failure.
  Future<ShoppingListOut?> createFromTemplate(
    String templateId, {
    String? name,
    String? description,
    String? defaultCategory,
    int? budget,
    String? storeId,
    String? color,
  }) async {
    if (state.createStatus == ShoppingMutationStatus.submitting) return null;
    state = state.copyWith(
      createStatus: ShoppingMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      var created = await _repository.createFromTemplate(
        templateId,
        cancelToken: _cancelToken,
      );
      final hasOverrides =
          name != null ||
          description != null ||
          defaultCategory != null ||
          budget != null ||
          storeId != null ||
          color != null;
      if (hasOverrides) {
        // PUT replaces every field, so unset overrides keep the copy's values.
        try {
          created = await _repository.updateList(
            created.id,
            ShoppingListUpdate(
              name: name ?? created.name,
              description: description ?? created.description,
              defaultCategory: defaultCategory ?? created.defaultCategory,
              budget: budget ?? created.budget,
              storeId: storeId,
              color: color,
            ),
            cancelToken: _cancelToken,
          );
        } catch (e) {
          if (e is DioException && e.type == DioExceptionType.cancel) {
            return null;
          }
          // The list exists with its items; keep it rather than fail.
          printError(e, null, '[ShoppingListsController] template override');
        }
      }
      if (!mounted) return created;
      state = state.copyWith(createStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query);
      return created;
    } catch (error) {
      if (!mounted || _isCancel(error)) return null;
      printError(
        error,
        null,
        '[ShoppingListsController] createFromTemplate failed',
      );
      state = state.copyWith(
        createStatus: ShoppingMutationStatus.failure,
        createError: error,
      );
    }
    return null;
  }

  /// Removes the list from [ShoppingListsState.items] right away and puts it
  /// back if the server refuses.
  Future<void> deleteList(String id) async {
    if (state.deleteStatus == ShoppingMutationStatus.submitting) return;
    final previousItems = state.items;
    final remaining = previousItems
        .where((list) => list.id != id)
        .toList(growable: false);
    state = state.copyWith(
      items: remaining,
      status: remaining.isEmpty && previousItems.isNotEmpty
          ? ShoppingListsStatus.empty
          : state.status,
      deleteStatus: ShoppingMutationStatus.submitting,
      clearDeleteError: true,
    );
    try {
      await _repository.deleteList(id, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(deleteStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query);
    } catch (error) {
      if (!mounted || _isCancel(error)) return;
      printError(error, null, '[ShoppingListsController] deleteList failed');
      state = state.copyWith(
        items: previousItems,
        status: previousItems.isEmpty
            ? state.status
            : ShoppingListsStatus.loaded,
        deleteStatus: ShoppingMutationStatus.failure,
        deleteError: error,
      );
    }
  }

  Future<void> completeList(String id) async {
    if (state.completeStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      completeStatus: ShoppingMutationStatus.submitting,
      clearCompleteError: true,
    );
    try {
      await _repository.completeList(id, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(completeStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query);
    } catch (error) {
      if (!mounted || _isCancel(error)) return;
      printError(error, null, '[ShoppingListsController] completeList failed');
      state = state.copyWith(
        completeStatus: ShoppingMutationStatus.failure,
        completeError: error,
      );
    }
  }

  /// Archives [id] right away (the list moves to the Archived tab before the
  /// request returns) and puts it back if the server refuses. Returns whether
  /// the archive was saved.
  Future<bool> archive(String id) => _setArchived(id, archived: true);

  /// Restores an archived list; the server puts it back to completed when it
  /// had been completed, otherwise active. Used by Undo and "Restore".
  Future<bool> unarchive(String id) => _setArchived(id, archived: false);

  Future<bool> _setArchived(String id, {required bool archived}) async {
    final previousItems = state.items;
    state = state.copyWith(
      items: [
        for (final list in previousItems)
          if (list.id == id && archived)
            list.copyWith(status: ShoppingListStatus.archived)
          else
            list,
      ],
      archiveStatus: ShoppingMutationStatus.submitting,
      clearArchiveError: true,
    );
    try {
      final updated = archived
          ? await _repository.archiveList(id, cancelToken: _cancelToken)
          : await _repository.unarchiveList(id, cancelToken: _cancelToken);
      if (!mounted) return true;
      state = state.copyWith(
        items: [
          for (final list in state.items) list.id == id ? updated : list,
        ],
        archiveStatus: ShoppingMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted || _isCancel(error)) return false;
      printError(error, null, '[ShoppingListsController] archive failed');
      state = state.copyWith(
        items: previousItems,
        archiveStatus: ShoppingMutationStatus.failure,
        archiveError: error,
      );
      return false;
    }
  }

  Future<void> saveAsTemplate(String id) async {
    if (state.archiveStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      archiveStatus: ShoppingMutationStatus.submitting,
      clearArchiveError: true,
    );
    try {
      await _repository.saveAsTemplate(id, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(archiveStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query);
    } catch (error) {
      if (!mounted || _isCancel(error)) return;
      printError(
        error,
        null,
        '[ShoppingListsController] saveAsTemplate failed',
      );
      state = state.copyWith(
        archiveStatus: ShoppingMutationStatus.failure,
        archiveError: error,
      );
    }
  }

  static bool _isCancel(Object error) =>
      error is DioException && error.type == DioExceptionType.cancel;

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: ShoppingMutationStatus.idle,
      clearCreateError: true,
    );
  }

  void clearCompleteFeedback() {
    state = state.copyWith(
      completeStatus: ShoppingMutationStatus.idle,
      clearCompleteError: true,
    );
  }

  void clearArchiveFeedback() {
    state = state.copyWith(
      archiveStatus: ShoppingMutationStatus.idle,
      clearArchiveError: true,
    );
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      deleteStatus: ShoppingMutationStatus.idle,
      clearDeleteError: true,
    );
  }

  Future<void> _applyQuery(ShoppingListQuery query) async {
    _searchDebounce?.cancel();
    await _loadPage(query: query, showLoadingState: true, refreshing: false);
  }

  Future<void> _loadPage({
    required ShoppingListQuery query,
    required bool showLoadingState,
    required bool refreshing,
  }) async {
    final requestId = ++_requestId;
    final previousItems = state.items;

    if (showLoadingState) {
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty
            ? ShoppingListsStatus.loading
            : state.status,
        clearError: true,
      );
    } else {
      state = state.copyWith(query: query, clearError: true);
    }

    try {
      final lists = await _repository.fetchLists(
        query,
        cancelToken: _cancelToken,
      );
      if (!mounted || requestId != _requestId) return;

      state = state.copyWith(
        query: query,
        items: lists,
        status: lists.isEmpty
            ? ShoppingListsStatus.empty
            : ShoppingListsStatus.loaded,
        clearError: true,
      );
    } catch (error) {
      if (!mounted || _isCancel(error) || requestId != _requestId) return;

      printError(error, null, '[ShoppingListsController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty
            ? ShoppingListsStatus.failure
            : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }
}
