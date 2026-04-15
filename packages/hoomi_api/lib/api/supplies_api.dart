//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class SuppliesApi {
  SuppliesApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get All Supplies Items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] categoryId:
  ///   Filter by category ID
  ///
  /// * [String] locationId:
  ///   Filter by location ID
  ///
  /// * [bool] lowStock:
  ///   Filter low stock items
  ///
  /// * [int] limit:
  ///   Page size (default 12)
  ///
  /// * [int] offset:
  ///   Page offset
  Future<Response> v1SuppliesItemsGetWithHttpInfo({ String? categoryId, String? locationId, bool? lowStock, int? limit, int? offset, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/supplies/items';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (categoryId != null) {
      queryParams.addAll(_queryParams('', 'categoryId', categoryId));
    }
    if (locationId != null) {
      queryParams.addAll(_queryParams('', 'locationId', locationId));
    }
    if (lowStock != null) {
      queryParams.addAll(_queryParams('', 'lowStock', lowStock));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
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

  /// Get All Supplies Items
  ///
  /// Parameters:
  ///
  /// * [String] categoryId:
  ///   Filter by category ID
  ///
  /// * [String] locationId:
  ///   Filter by location ID
  ///
  /// * [bool] lowStock:
  ///   Filter low stock items
  ///
  /// * [int] limit:
  ///   Page size (default 12)
  ///
  /// * [int] offset:
  ///   Page offset
  Future<RepoSuppliesItemPaginatedResult?> v1SuppliesItemsGet({ String? categoryId, String? locationId, bool? lowStock, int? limit, int? offset, }) async {
    final response = await v1SuppliesItemsGetWithHttpInfo( categoryId: categoryId, locationId: locationId, lowStock: lowStock, limit: limit, offset: offset, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSuppliesItemPaginatedResult',) as RepoSuppliesItemPaginatedResult;
    
    }
    return null;
  }

  /// Delete Supplies Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Supplies Item ID
  Future<Response> v1SuppliesItemsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/supplies/items/{id}'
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

  /// Delete Supplies Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Supplies Item ID
  Future<void> v1SuppliesItemsIdDelete(String id,) async {
    final response = await v1SuppliesItemsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Supplies Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Supplies Item ID
  Future<Response> v1SuppliesItemsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/supplies/items/{id}'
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

  /// Get Supplies Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Supplies Item ID
  Future<RepoSuppliesItemOut?> v1SuppliesItemsIdGet(String id,) async {
    final response = await v1SuppliesItemsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSuppliesItemOut',) as RepoSuppliesItemOut;
    
    }
    return null;
  }

  /// Update Supplies Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Supplies Item ID
  ///
  /// * [RepoSuppliesItemUpdate] repoSuppliesItemUpdate (required):
  ///   Supplies Item Data
  Future<Response> v1SuppliesItemsIdPutWithHttpInfo(String id, RepoSuppliesItemUpdate repoSuppliesItemUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/supplies/items/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoSuppliesItemUpdate;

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

  /// Update Supplies Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Supplies Item ID
  ///
  /// * [RepoSuppliesItemUpdate] repoSuppliesItemUpdate (required):
  ///   Supplies Item Data
  Future<RepoSuppliesItemOut?> v1SuppliesItemsIdPut(String id, RepoSuppliesItemUpdate repoSuppliesItemUpdate,) async {
    final response = await v1SuppliesItemsIdPutWithHttpInfo(id, repoSuppliesItemUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSuppliesItemOut',) as RepoSuppliesItemOut;
    
    }
    return null;
  }

  /// Restock Supplies Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Supplies Item ID
  ///
  /// * [RepoConsumeRequest] repoConsumeRequest (required):
  ///   Restock Data
  Future<Response> v1SuppliesItemsIdRestockPatchWithHttpInfo(String id, RepoConsumeRequest repoConsumeRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/supplies/items/{id}/restock'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoConsumeRequest;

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

  /// Restock Supplies Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Supplies Item ID
  ///
  /// * [RepoConsumeRequest] repoConsumeRequest (required):
  ///   Restock Data
  Future<RepoSuppliesItemOut?> v1SuppliesItemsIdRestockPatch(String id, RepoConsumeRequest repoConsumeRequest,) async {
    final response = await v1SuppliesItemsIdRestockPatchWithHttpInfo(id, repoConsumeRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSuppliesItemOut',) as RepoSuppliesItemOut;
    
    }
    return null;
  }

  /// Create Supplies Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoSuppliesItemCreate] repoSuppliesItemCreate (required):
  ///   Supplies Item Data
  Future<Response> v1SuppliesItemsPostWithHttpInfo(RepoSuppliesItemCreate repoSuppliesItemCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/supplies/items';

    // ignore: prefer_final_locals
    Object? postBody = repoSuppliesItemCreate;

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

  /// Create Supplies Item
  ///
  /// Parameters:
  ///
  /// * [RepoSuppliesItemCreate] repoSuppliesItemCreate (required):
  ///   Supplies Item Data
  Future<RepoSuppliesItemOut?> v1SuppliesItemsPost(RepoSuppliesItemCreate repoSuppliesItemCreate,) async {
    final response = await v1SuppliesItemsPostWithHttpInfo(repoSuppliesItemCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSuppliesItemOut',) as RepoSuppliesItemOut;
    
    }
    return null;
  }
}
