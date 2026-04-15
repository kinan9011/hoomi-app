//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class LendingApi {
  LendingApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get Lending History for Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<Response> v1ItemsIdLendingGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/lending'
      .replaceAll('{id}', id);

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

  /// Get Lending History for Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<List<RepoLendingRecordOut>?> v1ItemsIdLendingGet(String id,) async {
    final response = await v1ItemsIdLendingGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoLendingRecordOut>') as List)
        .cast<RepoLendingRecordOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Create Lending Record
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoLendingRecordCreate] repoLendingRecordCreate (required):
  ///   Lending Record
  Future<Response> v1ItemsIdLendingPostWithHttpInfo(String id, RepoLendingRecordCreate repoLendingRecordCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/lending'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoLendingRecordCreate;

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

  /// Create Lending Record
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoLendingRecordCreate] repoLendingRecordCreate (required):
  ///   Lending Record
  Future<RepoLendingRecordOut?> v1ItemsIdLendingPost(String id, RepoLendingRecordCreate repoLendingRecordCreate,) async {
    final response = await v1ItemsIdLendingPostWithHttpInfo(id, repoLendingRecordCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoLendingRecordOut',) as RepoLendingRecordOut;
    
    }
    return null;
  }

  /// Get Active (unreturned) Lending Records for Group
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1LendingActiveCountGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/lending/active-count';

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

  /// Get Active (unreturned) Lending Records for Group
  Future<V1ActiveLendingResponse?> v1LendingActiveCountGet() async {
    final response = await v1LendingActiveCountGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ActiveLendingResponse',) as V1ActiveLendingResponse;
    
    }
    return null;
  }

  /// Delete Lending Record
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Lending Record ID
  Future<Response> v1LendingIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/lending/{id}'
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

  /// Delete Lending Record
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Lending Record ID
  Future<void> v1LendingIdDelete(String id,) async {
    final response = await v1LendingIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Mark Lending Record as Returned
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Lending Record ID
  ///
  /// * [RepoLendingReturnBody] repoLendingReturnBody:
  ///   Return details
  Future<Response> v1LendingIdReturnPatchWithHttpInfo(String id, { RepoLendingReturnBody? repoLendingReturnBody, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/lending/{id}/return'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoLendingReturnBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Mark Lending Record as Returned
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Lending Record ID
  ///
  /// * [RepoLendingReturnBody] repoLendingReturnBody:
  ///   Return details
  Future<RepoLendingRecordOut?> v1LendingIdReturnPatch(String id, { RepoLendingReturnBody? repoLendingReturnBody, }) async {
    final response = await v1LendingIdReturnPatchWithHttpInfo(id,  repoLendingReturnBody: repoLendingReturnBody, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoLendingRecordOut',) as RepoLendingRecordOut;
    
    }
    return null;
  }
}
