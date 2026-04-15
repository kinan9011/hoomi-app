//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class LocationsApi {
  LocationsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get Location label
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  ///
  /// * [bool] print:
  ///   Print this label, defaults to false
  Future<Response> v1LabelmakerLocationIdGetWithHttpInfo(String id, { bool? print, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/labelmaker/location/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (print != null) {
      queryParams.addAll(_queryParams('', 'print', print));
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

  /// Get Location label
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  ///
  /// * [bool] print:
  ///   Print this label, defaults to false
  Future<String?> v1LabelmakerLocationIdGet(String id, { bool? print, }) async {
    final response = await v1LabelmakerLocationIdGetWithHttpInfo(id,  print: print, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'String',) as String;
    
    }
    return null;
  }

  /// Get All Locations
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [bool] filterChildren:
  ///   Filter locations with parents
  Future<Response> v1LocationsGetWithHttpInfo({ bool? filterChildren, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (filterChildren != null) {
      queryParams.addAll(_queryParams('', 'filterChildren', filterChildren));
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

  /// Get All Locations
  ///
  /// Parameters:
  ///
  /// * [bool] filterChildren:
  ///   Filter locations with parents
  Future<List<RepoLocationOutCount>?> v1LocationsGet({ bool? filterChildren, }) async {
    final response = await v1LocationsGetWithHttpInfo( filterChildren: filterChildren, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoLocationOutCount>') as List)
        .cast<RepoLocationOutCount>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete Location
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<Response> v1LocationsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/{id}'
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

  /// Delete Location
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<void> v1LocationsIdDelete(String id,) async {
    final response = await v1LocationsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Location
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<Response> v1LocationsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/{id}'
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

  /// Get Location
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<RepoLocationOut?> v1LocationsIdGet(String id,) async {
    final response = await v1LocationsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoLocationOut',) as RepoLocationOut;
    
    }
    return null;
  }

  /// Update Location
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  ///
  /// * [RepoLocationUpdate] repoLocationUpdate (required):
  ///   Location Data
  Future<Response> v1LocationsIdPutWithHttpInfo(String id, RepoLocationUpdate repoLocationUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoLocationUpdate;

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

  /// Update Location
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  ///
  /// * [RepoLocationUpdate] repoLocationUpdate (required):
  ///   Location Data
  Future<RepoLocationOut?> v1LocationsIdPut(String id, RepoLocationUpdate repoLocationUpdate,) async {
    final response = await v1LocationsIdPutWithHttpInfo(id, repoLocationUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoLocationOut',) as RepoLocationOut;
    
    }
    return null;
  }

  /// Create Location
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoLocationCreate] repoLocationCreate (required):
  ///   Location Data
  Future<Response> v1LocationsPostWithHttpInfo(RepoLocationCreate repoLocationCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations';

    // ignore: prefer_final_locals
    Object? postBody = repoLocationCreate;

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

  /// Create Location
  ///
  /// Parameters:
  ///
  /// * [RepoLocationCreate] repoLocationCreate (required):
  ///   Location Data
  Future<RepoLocationSummary?> v1LocationsPost(RepoLocationCreate repoLocationCreate,) async {
    final response = await v1LocationsPostWithHttpInfo(repoLocationCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoLocationSummary',) as RepoLocationSummary;
    
    }
    return null;
  }

  /// Get Locations Tree
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [bool] withItems:
  ///   include items in response tree
  Future<Response> v1LocationsTreeGetWithHttpInfo({ bool? withItems, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/tree';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (withItems != null) {
      queryParams.addAll(_queryParams('', 'withItems', withItems));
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

  /// Get Locations Tree
  ///
  /// Parameters:
  ///
  /// * [bool] withItems:
  ///   include items in response tree
  Future<List<RepoTreeItem>?> v1LocationsTreeGet({ bool? withItems, }) async {
    final response = await v1LocationsTreeGetWithHttpInfo( withItems: withItems, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoTreeItem>') as List)
        .cast<RepoTreeItem>()
        .toList(growable: false);

    }
    return null;
  }
}
