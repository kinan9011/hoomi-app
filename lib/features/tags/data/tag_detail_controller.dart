import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/tag_models.dart';
import 'tags_repository.dart';

// ---------------------------------------------------------------------------
// Status enum
// ---------------------------------------------------------------------------

enum TagDetailStatus { initial, loading, loaded, empty, failure }

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

class TagDetailState {
  const TagDetailState({
    required this.tagId,
    required this.status,
    this.tag,
    required this.items,
    required this.total,
    required this.page,
    required this.isLoadingMore,
    this.error,
  });

  const TagDetailState.initial(this.tagId)
    : status = TagDetailStatus.initial,
      tag = null,
      items = const [],
      total = 0,
      page = 1,
      isLoadingMore = false,
      error = null;

  static const pageSize = 25;

  final String tagId;
  final TagDetailStatus status;
  final InventoryTag? tag;
  final List<ItemSummary> items;
  final int total;
  final int page;
  final bool isLoadingMore;
  final Object? error;

  bool get hasMore => items.length < total;

  TagDetailState copyWith({
    TagDetailStatus? status,
    InventoryTag? tag,
    List<ItemSummary>? items,
    int? total,
    int? page,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return TagDetailState(
      tagId: tagId,
      status: status ?? this.status,
      tag: tag ?? this.tag,
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ---------------------------------------------------------------------------
// Controller
// ---------------------------------------------------------------------------

class TagDetailController extends StateNotifier<TagDetailState> {
  TagDetailController({
    required String tagId,
    required TagsRepository tagsRepository,
    required ItemsRepository itemsRepository,
    required CancelToken cancelToken,
  }) : _tagsRepo = tagsRepository,
       _itemsRepo = itemsRepository,
       _cancelToken = cancelToken,
       super(TagDetailState.initial(tagId));

  final TagsRepository _tagsRepo;
  final ItemsRepository _itemsRepo;
  final CancelToken _cancelToken;
  int _loadSeq = 0;

  /// Loads the tag and the first page of its items.
  ///
  /// Shows the full-screen spinner only on the first load; later calls
  /// (pull-to-refresh, after an edit, on a WebSocket event) keep the current
  /// content on screen and swap it when the response arrives.
  Future<void> load() async {
    final seq = ++_loadSeq;
    if (state.tag == null) {
      state = state.copyWith(status: TagDetailStatus.loading, clearError: true);
    }
    try {
      final results = await Future.wait([
        _tagsRepo.getTag(state.tagId, cancelToken: _cancelToken),
        _itemsRepo.fetchItems(
          ItemsQuery(
            tagIds: [state.tagId],
            page: 1,
            pageSize: TagDetailState.pageSize,
          ),
          cancelToken: _cancelToken,
        ),
      ]);
      if (!mounted || seq != _loadSeq) return;
      final tag = results[0] as InventoryTag;
      final page = results[1] as ItemsPage;
      state = TagDetailState(
        tagId: state.tagId,
        status: page.items.isEmpty
            ? TagDetailStatus.empty
            : TagDetailStatus.loaded,
        tag: tag,
        items: page.items,
        total: page.total,
        page: 1,
        isLoadingMore: false,
      );
    } catch (error) {
      if (_isCancel(error)) return;
      printError(error, null, '[TagDetailController] load failed');
      if (!mounted || seq != _loadSeq) return;
      // Keep showing what we have when a background refresh fails.
      state = state.tag == null
          ? state.copyWith(status: TagDetailStatus.failure, error: error)
          : state.copyWith(error: error);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    final seq = _loadSeq;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    try {
      final nextPage = state.page + 1;
      final page = await _itemsRepo.fetchItems(
        ItemsQuery(
          tagIds: [state.tagId],
          page: nextPage,
          pageSize: TagDetailState.pageSize,
        ),
        cancelToken: _cancelToken,
      );
      // A reload replaced the list meanwhile; this page no longer fits it.
      if (!mounted || seq != _loadSeq) return;
      final known = state.items.map((i) => i.id).toSet();
      state = state.copyWith(
        items: [
          ...state.items,
          ...page.items.where((i) => !known.contains(i.id)),
        ],
        total: page.total,
        page: nextPage,
        isLoadingMore: false,
      );
    } catch (error) {
      if (_isCancel(error)) return;
      printError(error, null, '[TagDetailController] loadMore failed');
      if (mounted) {
        state = state.copyWith(isLoadingMore: false, error: error);
      }
    }
  }

  /// Deletes the tag. Returns null on success, otherwise the error, so the
  /// screen can report it without losing what is on screen.
  Future<Object?> deleteTag() async {
    try {
      await _tagsRepo.deleteTag(state.tagId, cancelToken: _cancelToken);
      return null;
    } catch (error) {
      printError(error, null, '[TagDetailController] deleteTag failed');
      return error;
    }
  }

  static bool _isCancel(Object error) =>
      error is DioException && error.type == DioExceptionType.cancel;
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

final tagDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<TagDetailController, TagDetailState, String>((ref, tagId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = TagDetailController(
        tagId: tagId,
        tagsRepository: ref.read(tagsRepositoryProvider),
        itemsRepository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      // Renames on another device and items (un)tagged anywhere.
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            tagMutated: (_) => controller.load(),
            itemUpdated: (_) => controller.load(),
          );
        });
      });
      return controller;
    });
