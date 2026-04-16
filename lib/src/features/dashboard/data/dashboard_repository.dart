import 'package:hoomi_api/api.dart';

class DashboardRepository {
  final StatisticsApi _statisticsApi;
  final ItemsApi _itemsApi;

  DashboardRepository({
    required StatisticsApi statisticsApi,
    required ItemsApi itemsApi,
  })  : _statisticsApi = statisticsApi,
        _itemsApi = itemsApi;

  Future<RepoGroupStatistics?> getGeneralStats() async {
    return _statisticsApi.v1GroupsStatisticsGet();
  }

  Future<RepoPaginationResultRepoItemSummary?> getRecentItems(int limit) async {
    return _itemsApi.v1ItemsGet(pageSize: limit);
  }

  Future<List<RepoTotalsByOrganizer>?> getLocationStats() async {
    return _statisticsApi.v1GroupsStatisticsLocationsGet();
  }
}
