import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_api/api.dart';
import '../domain/item_filter.dart';
import '../data/items_repository.dart';

/// Notifier responsible for managing the state of item filters.
/// Includes debouncing logic for search queries to prevent excessive API calls.
class ItemFilterNotifier extends Notifier<ItemFilter> {
  Timer? _debounceTimer;

  @override
  ItemFilter build() {
    ref.onDispose(() => _debounceTimer?.cancel());
    return ItemFilter.initial();
  }

  /// Sets the search query with a debounce delay.
  void setSearchQuery(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      state = state.copyWith(searchQuery: query.isEmpty ? null : query);
    });
  }

  /// Toggles a tag in the filter.
  void toggleTag(String tagId) {
    final currentTags = List<String>.from(state.tagIds ?? []);
    if (currentTags.contains(tagId)) {
      currentTags.remove(tagId);
    } else {
      currentTags.add(tagId);
    }
    state = state.copyWith(tagIds: currentTags.isEmpty ? null : currentTags);
  }

  /// Sets the location filter.
  void setLocation(String locationId) {
    state = state.copyWith(locationIds: [locationId]);
  }

  /// Resets all filters to their initial state.
  void reset() {
    _debounceTimer?.cancel();
    state = ItemFilter.initial();
  }
}

/// Provider for the [ItemFilter] state.
final itemFilterProvider =
    NotifierProvider<ItemFilterNotifier, ItemFilter>(ItemFilterNotifier.new);

/// Controller responsible for fetching and managing the paginated list of items.
/// It reacts to changes in [itemFilterProvider] and resets to the first page.
class ItemsListController
    extends AutoDisposeAsyncNotifier<RepoPaginationResultRepoItemSummary?> {
  @override
  FutureOr<RepoPaginationResultRepoItemSummary?> build() async {
    final filter = ref.watch(itemFilterProvider);
    return _fetchItems(page: 1, filter: filter);
  }

  Future<RepoPaginationResultRepoItemSummary?> _fetchItems({
    required int page,
    required ItemFilter filter,
  }) async {
    return ref.read(itemsRepositoryProvider).getItems(
      page: page,
      filter: filter,
    );
  }

  /// Fetches the next page of items and appends them to the current list.
  Future<void> fetchNextPage() async {
    final currentState = state.value;
    if (currentState == null || state.isLoading) return;

    final currentPage = currentState.page ?? 1;
    final total = currentState.total ?? 0;
    final pageSize = currentState.pageSize ?? 20;

    // Check if we already fetched all items
    if (currentPage * pageSize >= total) {
      return;
    }

    // Set loading state while preserving previous data
    state =
        const AsyncLoading<RepoPaginationResultRepoItemSummary?>().copyWithPrevious(state);

    state = await AsyncValue.guard(() async {
      final filter = ref.read(itemFilterProvider);
      final nextResult =
          await _fetchItems(page: currentPage + 1, filter: filter);

      if (nextResult == null) return currentState;

      return RepoPaginationResultRepoItemSummary(
        items: [...currentState.items, ...nextResult.items],
        page: nextResult.page,
        pageSize: nextResult.pageSize,
        total: nextResult.total,
      );
    });
  }
}

/// Provider for the paginated items list.
final itemsListProvider = AsyncNotifierProvider.autoDispose<ItemsListController,
    RepoPaginationResultRepoItemSummary?>(ItemsListController.new);
