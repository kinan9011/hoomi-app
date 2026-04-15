//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class APIKeysApi {
  APIKeysApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get all API keys
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ApiKeysGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/api-keys';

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

  /// Get all API keys
  Future<List<RepoApiKeyOut>?> v1ApiKeysGet() async {
    final response = await v1ApiKeysGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoApiKeyOut>') as List)
        .cast<RepoApiKeyOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete an API key
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   API key ID
  Future<Response> v1ApiKeysIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/api-keys/{id}'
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

  /// Delete an API key
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   API key ID
  Future<void> v1ApiKeysIdDelete(String id,) async {
    final response = await v1ApiKeysIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update an API key
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   API key ID
  ///
  /// * [V1ApiKeyUpdateRequest] v1ApiKeyUpdateRequest (required):
  ///   API key details
  Future<Response> v1ApiKeysIdPutWithHttpInfo(String id, V1ApiKeyUpdateRequest v1ApiKeyUpdateRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/api-keys/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = v1ApiKeyUpdateRequest;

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

  /// Update an API key
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   API key ID
  ///
  /// * [V1ApiKeyUpdateRequest] v1ApiKeyUpdateRequest (required):
  ///   API key details
  Future<RepoApiKeyOut?> v1ApiKeysIdPut(String id, V1ApiKeyUpdateRequest v1ApiKeyUpdateRequest,) async {
    final response = await v1ApiKeysIdPutWithHttpInfo(id, v1ApiKeyUpdateRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoApiKeyOut',) as RepoApiKeyOut;
    
    }
    return null;
  }

  /// Create an API key
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1ApiKeyCreateRequest] v1ApiKeyCreateRequest (required):
  ///   API key details
  Future<Response> v1ApiKeysPostWithHttpInfo(V1ApiKeyCreateRequest v1ApiKeyCreateRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/api-keys';

    // ignore: prefer_final_locals
    Object? postBody = v1ApiKeyCreateRequest;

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

  /// Create an API key
  ///
  /// Parameters:
  ///
  /// * [V1ApiKeyCreateRequest] v1ApiKeyCreateRequest (required):
  ///   API key details
  Future<RepoApiKeyCreateResult?> v1ApiKeysPost(V1ApiKeyCreateRequest v1ApiKeyCreateRequest,) async {
    final response = await v1ApiKeysPostWithHttpInfo(v1ApiKeyCreateRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoApiKeyCreateResult',) as RepoApiKeyCreateResult;
    
    }
    return null;
  }
}
