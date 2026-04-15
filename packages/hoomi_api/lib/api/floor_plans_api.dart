//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class FloorPlansApi {
  FloorPlansApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Delete Floor Plan for Location
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<Response> v1LocationsIdFloorPlanDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/{id}/floor-plan'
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

  /// Delete Floor Plan for Location
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<void> v1LocationsIdFloorPlanDelete(String id,) async {
    final response = await v1LocationsIdFloorPlanDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Floor Plan for Location
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<Response> v1LocationsIdFloorPlanGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/{id}/floor-plan'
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

  /// Get Floor Plan for Location
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<RepoFloorPlanOut?> v1LocationsIdFloorPlanGet(String id,) async {
    final response = await v1LocationsIdFloorPlanGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFloorPlanOut',) as RepoFloorPlanOut;
    
    }
    return null;
  }

  /// Serve Floor Plan Image
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<Response> v1LocationsIdFloorPlanImageGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/{id}/floor-plan/image'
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

  /// Serve Floor Plan Image
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  Future<void> v1LocationsIdFloorPlanImageGet(String id,) async {
    final response = await v1LocationsIdFloorPlanImageGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Floor Plan Markers
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  ///
  /// * [Object] body (required):
  ///   Markers JSON array
  Future<Response> v1LocationsIdFloorPlanMarkersPutWithHttpInfo(String id, Object body,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/{id}/floor-plan/markers'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = body;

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

  /// Update Floor Plan Markers
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  ///
  /// * [Object] body (required):
  ///   Markers JSON array
  Future<void> v1LocationsIdFloorPlanMarkersPut(String id, Object body,) async {
    final response = await v1LocationsIdFloorPlanMarkersPutWithHttpInfo(id, body,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Create or replace Floor Plan for Location
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  ///
  /// * [MultipartFile] file (required):
  ///   Floor plan image
  Future<Response> v1LocationsIdFloorPlanPostWithHttpInfo(String id, MultipartFile file,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/locations/{id}/floor-plan'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['multipart/form-data'];

    bool hasFields = false;
    final mp = MultipartRequest('POST', Uri.parse(path));
    if (file != null) {
      hasFields = true;
      mp.fields[r'file'] = file.field;
      mp.files.add(file);
    }
    if (hasFields) {
      postBody = mp;
    }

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

  /// Create or replace Floor Plan for Location
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Location ID
  ///
  /// * [MultipartFile] file (required):
  ///   Floor plan image
  Future<RepoFloorPlanOut?> v1LocationsIdFloorPlanPost(String id, MultipartFile file,) async {
    final response = await v1LocationsIdFloorPlanPostWithHttpInfo(id, file,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFloorPlanOut',) as RepoFloorPlanOut;
    
    }
    return null;
  }
}
