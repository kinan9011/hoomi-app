import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum TagGroupsListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class TagGroupsListState {
  const TagGroupsListState({
    required this.status,
    required this.groups,
    required this.tags,
    this.error,
  });

  const TagGroupsListState.initial()
    : status = TagGroupsListStatus.initial,
      groups = const <TagGroupOut>[],
      tags = const <TagOut>[],
      error = null;

  final TagGroupsListStatus status;
  final List<TagGroupOut> groups;
  final List<TagOut> tags;
  final Object? error;

  /// All tags not assigned to any group (orphans).
  List<TagOut> get orphanTags =>
      tags.where((t) => t.tagGroupId == null).toList(growable: false);

  /// Tags belonging to the given group id.
  List<TagOut> tagsForGroup(String groupId) =>
      tags.where((t) => t.tagGroupId == groupId).toList(growable: false);

  TagGroupsListState copyWith({
    TagGroupsListStatus? status,
    List<TagGroupOut>? groups,
    List<TagOut>? tags,
    Object? error,
    bool clearError = false,
  }) {
    return TagGroupsListState(
      status: status ?? this.status,
      groups: groups ?? this.groups,
      tags: tags ?? this.tags,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final tagGroupsListControllerProvider =
    StateNotifierProvider<TagGroupsListController, TagGroupsListState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TagGroupsListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class TagGroupsListController extends StateNotifier<TagGroupsListState> {
  TagGroupsListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const TagGroupsListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: TagGroupsListStatus.loading,
      clearError: true,
    );
    try {
      final groups = await _repository.fetchTagGroups(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final tags = await _repository.fetchTags(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: TagGroupsListStatus.loaded,
        groups: groups,
        tags: tags,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TagGroupsListController] load failed');
      state = state.copyWith(status: TagGroupsListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TagGroupsListController] load failed');
      state = state.copyWith(status: TagGroupsListStatus.error, error: error);
    }
  }

  /// Optimistic reorder: re-index state.groups and fire API.
  /// On error, reverts by reloading.
  Future<void> reorder(int oldIndex, int newIndex) async {
    final adjustedNew = newIndex > oldIndex ? newIndex - 1 : newIndex;
    if (adjustedNew == oldIndex) return;
    final reordered = List<TagGroupOut>.from(state.groups);
    final moved = reordered.removeAt(oldIndex);
    reordered.insert(adjustedNew, moved);
    final withOrder = <TagGroupOut>[];
    for (var i = 0; i < reordered.length; i++) {
      withOrder.add(reordered[i].copyWith(displayOrder: i));
    }
    state = state.copyWith(groups: withOrder);
    try {
      await _repository.reorderTagGroups(
        ReorderRequest(
          items: withOrder
              .map((g) => ReorderItem(id: g.id, displayOrder: g.displayOrder))
              .toList(growable: false),
        ),
        cancelToken: _cancelToken,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TagGroupsListController] reorder failed');
      await load();
    }
  }

  Future<void> create(String name) async {
    try {
      final created = await _repository.createTagGroup(
        TagGroupCreate(name: name, displayOrder: state.groups.length),
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(groups: [...state.groups, created]);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TagGroupsListController] create failed');
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TagGroupsListController] create failed');
      state = state.copyWith(error: error);
      rethrow;
    }
  }

  Future<void> delete(String id) async {
    final removed = state.groups.where((g) => g.id == id).toList();
    final updated = state.groups
        .where((g) => g.id != id)
        .toList(growable: false);
    state = state.copyWith(groups: updated);
    try {
      await _repository.deleteTagGroup(id, cancelToken: _cancelToken);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TagGroupsListController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(groups: [...state.groups, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TagGroupsListController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(groups: [...state.groups, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    }
  }
}
