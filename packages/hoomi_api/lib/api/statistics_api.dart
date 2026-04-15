//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class StatisticsApi {
  StatisticsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get Group Statistics
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsStatisticsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/statistics';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get Group Statistics
  Future<RepoGroupStatistics?> v1GroupsStatisticsGet() async {
    final response = await v1GroupsStatisticsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoGroupStatistics',) as RepoGroupStatistics;
    
    }
    return null;
  }

  /// Get Location Statistics
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsStatisticsLocationsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/statistics/locations';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get Location Statistics
  Future<List<RepoTotalsByOrganizer>?> v1GroupsStatisticsLocationsGet() async {
    final response = await v1GroupsStatisticsLocationsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoTotalsByOrganizer>') as List)
        .cast<RepoTotalsByOrganizer>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get Maintenance Costs by Month
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] months:
  ///   months back (default 12)
  Future<Response> v1GroupsStatisticsMaintenanceCostsGetWithHttpInfo({ int? months, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/statistics/maintenance-costs';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (months != null) {
      queryParams.addAll(_queryParams('', 'months', months));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get Maintenance Costs by Month
  ///
  /// Parameters:
  ///
  /// * [int] months:
  ///   months back (default 12)
  Future<List<RepoMaintenanceCostByPeriod>?> v1GroupsStatisticsMaintenanceCostsGet({ int? months, }) async {
    final response = await v1GroupsStatisticsMaintenanceCostsGetWithHttpInfo( months: months, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoMaintenanceCostByPeriod>') as List)
        .cast<RepoMaintenanceCostByPeriod>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get Most Expensive Items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///   limit (default 10, max 50)
  Future<Response> v1GroupsStatisticsMostExpensiveGetWithHttpInfo({ int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/statistics/most-expensive';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get Most Expensive Items
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///   limit (default 10, max 50)
  Future<List<RepoItemSummary>?> v1GroupsStatisticsMostExpensiveGet({ int? limit, }) async {
    final response = await v1GroupsStatisticsMostExpensiveGetWithHttpInfo( limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoItemSummary>') as List)
        .cast<RepoItemSummary>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get Purchase Price Statistics
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] start:
  ///   start date
  ///
  /// * [String] end:
  ///   end date
  Future<Response> v1GroupsStatisticsPurchasePriceGetWithHttpInfo({ String? start, String? end, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/statistics/purchase-price';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (start != null) {
      queryParams.addAll(_queryParams('', 'start', start));
    }
    if (end != null) {
      queryParams.addAll(_queryParams('', 'end', end));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get Purchase Price Statistics
  ///
  /// Parameters:
  ///
  /// * [String] start:
  ///   start date
  ///
  /// * [String] end:
  ///   end date
  Future<RepoValueOverTime?> v1GroupsStatisticsPurchasePriceGet({ String? start, String? end, }) async {
    final response = await v1GroupsStatisticsPurchasePriceGetWithHttpInfo( start: start, end: end, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoValueOverTime',) as RepoValueOverTime;
    
    }
    return null;
  }

  /// Get Tags Statistics
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsStatisticsTagsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/statistics/tags';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get Tags Statistics
  Future<List<RepoTotalsByOrganizer>?> v1GroupsStatisticsTagsGet() async {
    final response = await v1GroupsStatisticsTagsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoTotalsByOrganizer>') as List)
        .cast<RepoTotalsByOrganizer>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get Warranty Expiring Items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] days:
  ///   days ahead (default 30)
  Future<Response> v1GroupsStatisticsWarrantyExpiringGetWithHttpInfo({ int? days, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/statistics/warranty-expiring';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (days != null) {
      queryParams.addAll(_queryParams('', 'days', days));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Get Warranty Expiring Items
  ///
  /// Parameters:
  ///
  /// * [int] days:
  ///   days ahead (default 30)
  Future<List<RepoItemSummary>?> v1GroupsStatisticsWarrantyExpiringGet({ int? days, }) async {
    final response = await v1GroupsStatisticsWarrantyExpiringGetWithHttpInfo( days: days, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoItemSummary>') as List)
        .cast<RepoItemSummary>()
        .toList(growable: false);

    }
    return null;
  }
}
