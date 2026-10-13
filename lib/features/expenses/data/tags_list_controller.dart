import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum TagsListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class TagsListState {
  const TagsListState({
    required this.status,
    required this.tags,
    required this.groupId,
    this.error,
  });

  const TagsListState.initial()
    : status = TagsListStatus.initial,
      tags = const <TagOut>[],
      groupId = null,
      error = null;

  final TagsListStatus status;
  final List<TagOut> tags;
  final String? groupId;
  final Object? error;

  TagsListState copyWith({
    TagsListStatus? status,
    List<TagOut>? tags,
    String? groupId,
    bool clearGroupId = false,
    Object? error,
    bool clearError = false,
  }) {
    return TagsListState(
      status: status ?? this.status,
      tags: tags ?? this.tags,
      groupId: clearGroupId ? null : (groupId ?? this.groupId),
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

/// Family by `String?` — null means "all tags" (GET /tags without a filter),
/// non-null means "tags for that group".
final tagsListControllerProvider =
    StateNotifierProvider.family<TagsListController, TagsListState, String?>((
      ref,
      groupId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TagsListController(
        repository: ref.read(expensesRepositoryProvider),
        groupId: groupId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class TagsListController extends StateNotifier<TagsListState> {
  TagsListController({
    required ExpensesRepository repository,
    required String? groupId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _groupId = groupId,
       _cancelToken = cancelToken,
       super(const TagsListState.initial());

  final ExpensesRepository _repository;
  final String? _groupId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(status: TagsListStatus.loading, clearError: true);
    try {
      final tags = await _repository.fetchTags(
        tagGroupId: _groupId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: TagsListStatus.loaded,
        tags: tags,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TagsListController] load failed');
      state = state.copyWith(status: TagsListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TagsListController] load failed');
      state = state.copyWith(status: TagsListStatus.error, error: error);
    }
  }

  Future<void> reorder(int oldIndex, int newIndex) async {
    final adjustedNew = newIndex > oldIndex ? newIndex - 1 : newIndex;
    if (adjustedNew == oldIndex) return;
    final reordered = List<TagOut>.from(state.tags);
    final moved = reordered.removeAt(oldIndex);
    reordered.insert(adjustedNew, moved);
    final withOrder = <TagOut>[];
    for (var i = 0; i < reordered.length; i++) {
      withOrder.add(reordered[i].copyWith(displayOrder: i));
    }
    state = state.copyWith(tags: withOrder);
    try {
      await _repository.reorderTags(
        ReorderRequest(
          items: withOrder
              .map((t) => ReorderItem(id: t.id, displayOrder: t.displayOrder))
              .toList(growable: false),
        ),
        cancelToken: _cancelToken,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TagsListController] reorder failed');
      await load();
    }
  }

  Future<TagOut> create({required String name, required String color}) async {
    try {
      final created = await _repository.createTag(
        TagCreate(
          name: name,
          color: color,
          displayOrder: state.tags.length,
          tagGroupId: _groupId,
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return created;
      state = state.copyWith(tags: [...state.tags, created], clearError: true);
      return created;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[TagsListController] create failed');
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[TagsListController] create failed');
      rethrow;
    }
  }

  /// True when another loaded tag already uses [name] (trimmed,
  /// case-insensitive). The backend does not enforce unique tag names.
  bool isNameTaken(String name, {String? exceptId}) {
    final needle = name.trim().toLowerCase();
    return state.tags.any(
      (t) => t.id != exceptId && t.name.trim().toLowerCase() == needle,
    );
  }

  /// PUT /tags/{id} — rename / recolour a tag.
  Future<TagOut> update(
    String id, {
    required String name,
    required String color,
  }) async {
    try {
      final updated = await _repository.updateTag(
        id,
        TagUpdate(name: name, color: color),
        cancelToken: _cancelToken,
      );
      if (!mounted) return updated;
      state = state.copyWith(
        tags: [for (final t in state.tags) t.id == id ? updated : t],
        clearError: true,
      );
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (mounted) {
        printError(error, null, '[TagsListController] update failed');
      }
      rethrow;
    } catch (error) {
      if (mounted) {
        printError(error, null, '[TagsListController] update failed');
      }
      rethrow;
    }
  }

  /// Optimistic delete; restores the tag at its original position on error.
  Future<void> delete(String id) async {
    final previous = state.tags;
    state = state.copyWith(
      tags: previous.where((t) => t.id != id).toList(growable: false),
    );
    try {
      await _repository.deleteTag(id, cancelToken: _cancelToken);
      if (mounted) state = state.copyWith(clearError: true);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TagsListController] delete failed');
      state = state.copyWith(tags: previous);
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TagsListController] delete failed');
      state = state.copyWith(tags: previous);
      rethrow;
    }
  }
}
