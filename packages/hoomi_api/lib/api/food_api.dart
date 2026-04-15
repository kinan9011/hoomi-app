//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class FoodApi {
  FoodApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get All Food Categories
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1FoodCategoriesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/categories';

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

  /// Get All Food Categories
  Future<List<RepoFoodCategoryOut>?> v1FoodCategoriesGet() async {
    final response = await v1FoodCategoriesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoFoodCategoryOut>') as List)
        .cast<RepoFoodCategoryOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete Food Category
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Category ID
  Future<Response> v1FoodCategoriesIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/categories/{id}'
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

  /// Delete Food Category
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Category ID
  Future<void> v1FoodCategoriesIdDelete(String id,) async {
    final response = await v1FoodCategoriesIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Food Category
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Category ID
  Future<Response> v1FoodCategoriesIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/categories/{id}'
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

  /// Get Food Category
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Category ID
  Future<RepoFoodCategoryOut?> v1FoodCategoriesIdGet(String id,) async {
    final response = await v1FoodCategoriesIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodCategoryOut',) as RepoFoodCategoryOut;
    
    }
    return null;
  }

  /// Update Food Category
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Category ID
  ///
  /// * [RepoFoodCategoryUpdate] repoFoodCategoryUpdate (required):
  ///   Food Category Data
  Future<Response> v1FoodCategoriesIdPutWithHttpInfo(String id, RepoFoodCategoryUpdate repoFoodCategoryUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/categories/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoFoodCategoryUpdate;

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

  /// Update Food Category
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Category ID
  ///
  /// * [RepoFoodCategoryUpdate] repoFoodCategoryUpdate (required):
  ///   Food Category Data
  Future<RepoFoodCategoryOut?> v1FoodCategoriesIdPut(String id, RepoFoodCategoryUpdate repoFoodCategoryUpdate,) async {
    final response = await v1FoodCategoriesIdPutWithHttpInfo(id, repoFoodCategoryUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodCategoryOut',) as RepoFoodCategoryOut;
    
    }
    return null;
  }

  /// Create Food Category
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoFoodCategoryCreate] repoFoodCategoryCreate (required):
  ///   Food Category Data
  Future<Response> v1FoodCategoriesPostWithHttpInfo(RepoFoodCategoryCreate repoFoodCategoryCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/categories';

    // ignore: prefer_final_locals
    Object? postBody = repoFoodCategoryCreate;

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

  /// Create Food Category
  ///
  /// Parameters:
  ///
  /// * [RepoFoodCategoryCreate] repoFoodCategoryCreate (required):
  ///   Food Category Data
  Future<RepoFoodCategoryOut?> v1FoodCategoriesPost(RepoFoodCategoryCreate repoFoodCategoryCreate,) async {
    final response = await v1FoodCategoriesPostWithHttpInfo(repoFoodCategoryCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodCategoryOut',) as RepoFoodCategoryOut;
    
    }
    return null;
  }

  /// Get All Food Items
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
  /// * [bool] expired:
  ///   Filter expired items
  ///
  /// * [bool] lowStock:
  ///   Filter low stock items
  ///
  /// * [int] limit:
  ///   Page size (default 12)
  ///
  /// * [int] offset:
  ///   Page offset
  Future<Response> v1FoodItemsGetWithHttpInfo({ String? categoryId, String? locationId, bool? expired, bool? lowStock, int? limit, int? offset, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/items';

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
    if (expired != null) {
      queryParams.addAll(_queryParams('', 'expired', expired));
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

  /// Get All Food Items
  ///
  /// Parameters:
  ///
  /// * [String] categoryId:
  ///   Filter by category ID
  ///
  /// * [String] locationId:
  ///   Filter by location ID
  ///
  /// * [bool] expired:
  ///   Filter expired items
  ///
  /// * [bool] lowStock:
  ///   Filter low stock items
  ///
  /// * [int] limit:
  ///   Page size (default 12)
  ///
  /// * [int] offset:
  ///   Page offset
  Future<RepoFoodItemPaginatedResult?> v1FoodItemsGet({ String? categoryId, String? locationId, bool? expired, bool? lowStock, int? limit, int? offset, }) async {
    final response = await v1FoodItemsGetWithHttpInfo( categoryId: categoryId, locationId: locationId, expired: expired, lowStock: lowStock, limit: limit, offset: offset, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodItemPaginatedResult',) as RepoFoodItemPaginatedResult;
    
    }
    return null;
  }

  /// Consume Food Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  ///
  /// * [RepoConsumeRequest] repoConsumeRequest (required):
  ///   Consume Data
  Future<Response> v1FoodItemsIdConsumePatchWithHttpInfo(String id, RepoConsumeRequest repoConsumeRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/items/{id}/consume'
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

  /// Consume Food Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  ///
  /// * [RepoConsumeRequest] repoConsumeRequest (required):
  ///   Consume Data
  Future<RepoFoodItemOut?> v1FoodItemsIdConsumePatch(String id, RepoConsumeRequest repoConsumeRequest,) async {
    final response = await v1FoodItemsIdConsumePatchWithHttpInfo(id, repoConsumeRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodItemOut',) as RepoFoodItemOut;
    
    }
    return null;
  }

  /// Delete Food Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  Future<Response> v1FoodItemsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/items/{id}'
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

  /// Delete Food Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  Future<void> v1FoodItemsIdDelete(String id,) async {
    final response = await v1FoodItemsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Food Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  Future<Response> v1FoodItemsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/items/{id}'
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

  /// Get Food Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  Future<RepoFoodItemOut?> v1FoodItemsIdGet(String id,) async {
    final response = await v1FoodItemsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodItemOut',) as RepoFoodItemOut;
    
    }
    return null;
  }

  /// Mark Food Item as Consumed
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  Future<Response> v1FoodItemsIdMarkConsumedPutWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/items/{id}/mark-consumed'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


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

  /// Mark Food Item as Consumed
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  Future<RepoFoodItemOut?> v1FoodItemsIdMarkConsumedPut(String id,) async {
    final response = await v1FoodItemsIdMarkConsumedPutWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodItemOut',) as RepoFoodItemOut;
    
    }
    return null;
  }

  /// Update Food Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  ///
  /// * [RepoFoodItemUpdate] repoFoodItemUpdate (required):
  ///   Food Item Data
  Future<Response> v1FoodItemsIdPutWithHttpInfo(String id, RepoFoodItemUpdate repoFoodItemUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/items/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoFoodItemUpdate;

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

  /// Update Food Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Food Item ID
  ///
  /// * [RepoFoodItemUpdate] repoFoodItemUpdate (required):
  ///   Food Item Data
  Future<RepoFoodItemOut?> v1FoodItemsIdPut(String id, RepoFoodItemUpdate repoFoodItemUpdate,) async {
    final response = await v1FoodItemsIdPutWithHttpInfo(id, repoFoodItemUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodItemOut',) as RepoFoodItemOut;
    
    }
    return null;
  }

  /// Create Food Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoFoodItemCreate] repoFoodItemCreate (required):
  ///   Food Item Data
  Future<Response> v1FoodItemsPostWithHttpInfo(RepoFoodItemCreate repoFoodItemCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/food/items';

    // ignore: prefer_final_locals
    Object? postBody = repoFoodItemCreate;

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

  /// Create Food Item
  ///
  /// Parameters:
  ///
  /// * [RepoFoodItemCreate] repoFoodItemCreate (required):
  ///   Food Item Data
  Future<RepoFoodItemOut?> v1FoodItemsPost(RepoFoodItemCreate repoFoodItemCreate,) async {
    final response = await v1FoodItemsPostWithHttpInfo(repoFoodItemCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFoodItemOut',) as RepoFoodItemOut;
    
    }
    return null;
  }
}
