//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ItemMaintenanceApi {
  ItemMaintenanceApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get Maintenance Log
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] status:
  Future<Response> v1ItemsIdMaintenanceGetWithHttpInfo(String id, { String? status, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/maintenance'
      .replaceAll('{id}', id);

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

  /// Get Maintenance Log
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] status:
  Future<List<RepoMaintenanceEntryWithDetails>?> v1ItemsIdMaintenanceGet(String id, { String? status, }) async {
    final response = await v1ItemsIdMaintenanceGetWithHttpInfo(id,  status: status, );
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

  /// Create Maintenance Entry
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoMaintenanceEntryCreate] repoMaintenanceEntryCreate (required):
  ///   Entry Data
  Future<Response> v1ItemsIdMaintenancePostWithHttpInfo(String id, RepoMaintenanceEntryCreate repoMaintenanceEntryCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/maintenance'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoMaintenanceEntryCreate;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create Maintenance Entry
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoMaintenanceEntryCreate] repoMaintenanceEntryCreate (required):
  ///   Entry Data
  Future<RepoMaintenanceEntry?> v1ItemsIdMaintenancePost(String id, RepoMaintenanceEntryCreate repoMaintenanceEntryCreate,) async {
    final response = await v1ItemsIdMaintenancePostWithHttpInfo(id, repoMaintenanceEntryCreate,);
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
