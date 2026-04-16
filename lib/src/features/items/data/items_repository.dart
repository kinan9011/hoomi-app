import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_api/api.dart';
import '../../../services/api_client_provider.dart';
import '../domain/item_filter.dart';

/// Repository responsible for fetching items and managing item-related data operations.
class ItemsRepository {
  final ItemsApi _itemsApi;

  ItemsRepository({required ItemsApi itemsApi}) : _itemsApi = itemsApi;

  /// Fetches a paginated list of items based on the provided filter and pagination parameters.
  ///
  /// Maps [ItemFilter] fields to [ItemsApi.v1ItemsGet] parameters:
  /// - `filter.searchQuery` -> `q`
  /// - `filter.tagIds` -> `tags`
  /// - `filter.locationIds` -> `locations`
  Future<RepoPaginationResultRepoItemSummary?> getItems({
    int page = 1,
    int pageSize = 20,
    ItemFilter? filter,
  }) async {
    return _itemsApi.v1ItemsGet(
      page: page,
      pageSize: pageSize,
      q: filter?.searchQuery,
      tags: filter?.tagIds,
      locations: filter?.locationIds,
    );
  }

  /// Fetches a single item by its ID.
  Future<RepoItemOut?> getItem(String id) async {
    return _itemsApi.v1ItemsIdGet(id);
  }
}

/// Provider for the [ItemsRepository] instance.
final itemsRepositoryProvider = Provider<ItemsRepository>((ref) {
  final apiClient = ref.watch(hoomiApiProvider);
  return ItemsRepository(itemsApi: ItemsApi(apiClient));
});
