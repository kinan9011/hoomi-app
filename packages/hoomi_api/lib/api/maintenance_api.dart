//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class MaintenanceApi {
  MaintenanceApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Query All Maintenance
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] status:
  Future<Response> v1MaintenanceGetWithHttpInfo({ String? status, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/maintenance';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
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

  /// Query All Maintenance
  ///
  /// Parameters:
  ///
  /// * [String] status:
  Future<List<RepoMaintenanceEntryWithDetails>?> v1MaintenanceGet({ String? status, }) async {
    final response = await v1MaintenanceGetWithHttpInfo( status: status, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoMaintenanceEntryWithDetails>') as List)
        .cast<RepoMaintenanceEntryWithDetails>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete Maintenance Entry
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Maintenance ID
  Future<Response> v1MaintenanceIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/maintenance/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Delete Maintenance Entry
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Maintenance ID
  Future<void> v1MaintenanceIdDelete(String id,) async {
    final response = await v1MaintenanceIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Maintenance Entry
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Maintenance ID
  ///
  /// * [RepoMaintenanceEntryUpdate] repoMaintenanceEntryUpdate (required):
  ///   Entry Data
  Future<Response> v1MaintenanceIdPutWithHttpInfo(String id, RepoMaintenanceEntryUpdate repoMaintenanceEntryUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/maintenance/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoMaintenanceEntryUpdate;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Update Maintenance Entry
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Maintenance ID
  ///
  /// * [RepoMaintenanceEntryUpdate] repoMaintenanceEntryUpdate (required):
  ///   Entry Data
  Future<RepoMaintenanceEntry?> v1MaintenanceIdPut(String id, RepoMaintenanceEntryUpdate repoMaintenanceEntryUpdate,) async {
    final response = await v1MaintenanceIdPutWithHttpInfo(id, repoMaintenanceEntryUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoMaintenanceEntry',) as RepoMaintenanceEntry;
    
    }
    return null;
  }
}
