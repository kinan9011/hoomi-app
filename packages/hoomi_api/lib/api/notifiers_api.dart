//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class NotifiersApi {
  NotifiersApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get Notifiers
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1NotifiersGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifiers';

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

  /// Get Notifiers
  Future<List<RepoNotifierOut>?> v1NotifiersGet() async {
    final response = await v1NotifiersGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoNotifierOut>') as List)
        .cast<RepoNotifierOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete a Notifier
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Notifier ID
  Future<Response> v1NotifiersIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifiers/{id}'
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

  /// Delete a Notifier
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Notifier ID
  Future<void> v1NotifiersIdDelete(String id,) async {
    final response = await v1NotifiersIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Notifier
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Notifier ID
  ///
  /// * [RepoNotifierUpdate] repoNotifierUpdate (required):
  ///   Notifier Data
  Future<Response> v1NotifiersIdPutWithHttpInfo(String id, RepoNotifierUpdate repoNotifierUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifiers/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoNotifierUpdate;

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

  /// Update Notifier
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Notifier ID
  ///
  /// * [RepoNotifierUpdate] repoNotifierUpdate (required):
  ///   Notifier Data
  Future<RepoNotifierOut?> v1NotifiersIdPut(String id, RepoNotifierUpdate repoNotifierUpdate,) async {
    final response = await v1NotifiersIdPutWithHttpInfo(id, repoNotifierUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoNotifierOut',) as RepoNotifierOut;
    
    }
    return null;
  }

  /// Create Notifier
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoNotifierCreate] repoNotifierCreate (required):
  ///   Notifier Data
  Future<Response> v1NotifiersPostWithHttpInfo(RepoNotifierCreate repoNotifierCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifiers';

    // ignore: prefer_final_locals
    Object? postBody = repoNotifierCreate;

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

  /// Create Notifier
  ///
  /// Parameters:
  ///
  /// * [RepoNotifierCreate] repoNotifierCreate (required):
  ///   Notifier Data
  Future<RepoNotifierOut?> v1NotifiersPost(RepoNotifierCreate repoNotifierCreate,) async {
    final response = await v1NotifiersPostWithHttpInfo(repoNotifierCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoNotifierOut',) as RepoNotifierOut;
    
    }
    return null;
  }

  /// Test Notifier
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] url (required):
  ///   URL
  Future<Response> v1NotifiersTestPostWithHttpInfo(String url,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifiers/test';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'url', url));

    const contentTypes = <String>[];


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

  /// Test Notifier
  ///
  /// Parameters:
  ///
  /// * [String] url (required):
  ///   URL
  Future<void> v1NotifiersTestPost(String url,) async {
    final response = await v1NotifiersTestPostWithHttpInfo(url,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }
}
