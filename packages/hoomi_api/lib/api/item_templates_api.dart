//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ItemTemplatesApi {
  ItemTemplatesApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get All Item Templates
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1TemplatesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/templates';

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

  /// Get All Item Templates
  Future<List<RepoItemTemplateSummary>?> v1TemplatesGet() async {
    final response = await v1TemplatesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoItemTemplateSummary>') as List)
        .cast<RepoItemTemplateSummary>()
        .toList(growable: false);

    }
    return null;
  }

  /// Create Item from Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  ///
  /// * [V1ItemTemplateCreateItemRequest] v1ItemTemplateCreateItemRequest (required):
  ///   Item Data
  Future<Response> v1TemplatesIdCreateItemPostWithHttpInfo(String id, V1ItemTemplateCreateItemRequest v1ItemTemplateCreateItemRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/templates/{id}/create-item'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = v1ItemTemplateCreateItemRequest;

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

  /// Create Item from Template
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  ///
  /// * [V1ItemTemplateCreateItemRequest] v1ItemTemplateCreateItemRequest (required):
  ///   Item Data
  Future<RepoItemOut?> v1TemplatesIdCreateItemPost(String id, V1ItemTemplateCreateItemRequest v1ItemTemplateCreateItemRequest,) async {
    final response = await v1TemplatesIdCreateItemPostWithHttpInfo(id, v1ItemTemplateCreateItemRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoItemOut',) as RepoItemOut;
    
    }
    return null;
  }

  /// Delete Item Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  Future<Response> v1TemplatesIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/templates/{id}'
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

  /// Delete Item Template
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  Future<void> v1TemplatesIdDelete(String id,) async {
    final response = await v1TemplatesIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Item Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  Future<Response> v1TemplatesIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/templates/{id}'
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

  /// Get Item Template
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  Future<RepoItemTemplateOut?> v1TemplatesIdGet(String id,) async {
    final response = await v1TemplatesIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoItemTemplateOut',) as RepoItemTemplateOut;
    
    }
    return null;
  }

  /// Update Item Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  ///
  /// * [RepoItemTemplateUpdate] repoItemTemplateUpdate (required):
  ///   Template Data
  Future<Response> v1TemplatesIdPutWithHttpInfo(String id, RepoItemTemplateUpdate repoItemTemplateUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/templates/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoItemTemplateUpdate;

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

  /// Update Item Template
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  ///
  /// * [RepoItemTemplateUpdate] repoItemTemplateUpdate (required):
  ///   Template Data
  Future<RepoItemTemplateOut?> v1TemplatesIdPut(String id, RepoItemTemplateUpdate repoItemTemplateUpdate,) async {
    final response = await v1TemplatesIdPutWithHttpInfo(id, repoItemTemplateUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoItemTemplateOut',) as RepoItemTemplateOut;
    
    }
    return null;
  }

  /// Create Item Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoItemTemplateCreate] repoItemTemplateCreate (required):
  ///   Template Data
  Future<Response> v1TemplatesPostWithHttpInfo(RepoItemTemplateCreate repoItemTemplateCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/templates';

    // ignore: prefer_final_locals
    Object? postBody = repoItemTemplateCreate;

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

  /// Create Item Template
  ///
  /// Parameters:
  ///
  /// * [RepoItemTemplateCreate] repoItemTemplateCreate (required):
  ///   Template Data
  Future<RepoItemTemplateOut?> v1TemplatesPost(RepoItemTemplateCreate repoItemTemplateCreate,) async {
    final response = await v1TemplatesPostWithHttpInfo(repoItemTemplateCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoItemTemplateOut',) as RepoItemTemplateOut;
    
    }
    return null;
  }
}
