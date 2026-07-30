import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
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
    String? tagId,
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
      tagId: tagId ?? this.tagId,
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

  Future<void> load() async {
    state = state.copyWith(status: TagDetailStatus.loading, clearError: true);
    try {
      final tag = await _tagsRepo.getTag(
        state.tagId,
        cancelToken: _cancelToken,
      );
      final page = await _itemsRepo.fetchItems(
        ItemsQuery(tagIds: [state.tagId], page: 1, pageSize: 25),
        cancelToken: _cancelToken,
      );
      if (mounted) {
        state = state.copyWith(
          status: page.items.isEmpty
              ? TagDetailStatus.empty
              : TagDetailStatus.loaded,
          tag: tag,
          items: page.items,
          total: page.total,
          page: 1,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TagDetailController] load failed');
      if (mounted) {
        state = state.copyWith(status: TagDetailStatus.failure, error: e);
      }
    } catch (error) {
      printError(error, null, '[TagDetailController] load failed');
      if (mounted) {
        state = state.copyWith(status: TagDetailStatus.failure, error: error);
      }
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true);
    try {
      final nextPage = state.page + 1;
      final page = await _itemsRepo.fetchItems(
        ItemsQuery(tagIds: [state.tagId], page: nextPage, pageSize: 25),
        cancelToken: _cancelToken,
      );
      if (mounted) {
        state = state.copyWith(
          items: [...state.items, ...page.items],
          total: page.total,
          page: nextPage,
          isLoadingMore: false,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TagDetailController] loadMore failed');
      if (mounted) {
        state = state.copyWith(isLoadingMore: false, error: e);
      }
    } catch (error) {
      printError(error, null, '[TagDetailController] loadMore failed');
      if (mounted) {
        state = state.copyWith(isLoadingMore: false, error: error);
      }
    }
  }

  Future<void> deleteTag(BuildContext context) async {
    try {
      await _tagsRepo.deleteTag(state.tagId, cancelToken: _cancelToken);
      if (mounted && context.mounted) Navigator.of(context).maybePop();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TagDetailController] deleteTag failed');
      if (mounted) {
        state = state.copyWith(status: TagDetailStatus.failure, error: e);
      }
    } catch (error) {
      printError(error, null, '[TagDetailController] deleteTag failed');
      if (mounted) {
        state = state.copyWith(status: TagDetailStatus.failure, error: error);
      }
    }
  }

  Future<void> reload() async {
    state = TagDetailState.initial(state.tagId);
    await load();
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

final tagDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<TagDetailController, TagDetailState, String>((ref, tagId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TagDetailController(
        tagId: tagId,
        tagsRepository: ref.read(tagsRepositoryProvider),
        itemsRepository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });
