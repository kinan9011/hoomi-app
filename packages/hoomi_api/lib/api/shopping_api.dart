//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ShoppingApi {
  ShoppingApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get Shopping Purchase Frequency
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///   Maximum number of items to return (default 20)
  Future<Response> v1ShoppingAnalyticsFrequencyGetWithHttpInfo({ int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/analytics/frequency';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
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

  /// Get Shopping Purchase Frequency
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///   Maximum number of items to return (default 20)
  Future<RepoFrequencyResult?> v1ShoppingAnalyticsFrequencyGet({ int? limit, }) async {
    final response = await v1ShoppingAnalyticsFrequencyGetWithHttpInfo( limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoFrequencyResult',) as RepoFrequencyResult;
    
    }
    return null;
  }

  /// Get Seasonal Shopping Suggestions
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] month:
  ///   Target month (1-12, defaults to current month)
  Future<Response> v1ShoppingAnalyticsSeasonalGetWithHttpInfo({ int? month, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/analytics/seasonal';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (month != null) {
      queryParams.addAll(_queryParams('', 'month', month));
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

  /// Get Seasonal Shopping Suggestions
  ///
  /// Parameters:
  ///
  /// * [int] month:
  ///   Target month (1-12, defaults to current month)
  Future<RepoSeasonalResult?> v1ShoppingAnalyticsSeasonalGet({ int? month, }) async {
    final response = await v1ShoppingAnalyticsSeasonalGetWithHttpInfo( month: month, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSeasonalResult',) as RepoSeasonalResult;
    
    }
    return null;
  }

  /// Get Shopping Spending Overview
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] period:
  ///   Grouping period: week, month (default), year
  ///
  /// * [int] months:
  ///   Number of months of history to include (default 3)
  Future<Response> v1ShoppingAnalyticsSpendingGetWithHttpInfo({ String? period, int? months, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/analytics/spending';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (period != null) {
      queryParams.addAll(_queryParams('', 'period', period));
    }
    if (months != null) {
      queryParams.addAll(_queryParams('', 'months', months));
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

  /// Get Shopping Spending Overview
  ///
  /// Parameters:
  ///
  /// * [String] period:
  ///   Grouping period: week, month (default), year
  ///
  /// * [int] months:
  ///   Number of months of history to include (default 3)
  Future<RepoSpendingOverview?> v1ShoppingAnalyticsSpendingGet({ String? period, int? months, }) async {
    final response = await v1ShoppingAnalyticsSpendingGetWithHttpInfo( period: period, months: months, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSpendingOverview',) as RepoSpendingOverview;
    
    }
    return null;
  }

  /// Move Shopping Item to Another List
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  ///
  /// * [Object] body (required):
  ///   Target List ID
  Future<Response> v1ShoppingItemsIdMovePatchWithHttpInfo(String id, Object body,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/items/{id}/move'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = body;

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

  /// Move Shopping Item to Another List
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  ///
  /// * [Object] body (required):
  ///   Target List ID
  Future<RepoShoppingItemOut?> v1ShoppingItemsIdMovePatch(String id, Object body,) async {
    final response = await v1ShoppingItemsIdMovePatchWithHttpInfo(id, body,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingItemOut',) as RepoShoppingItemOut;
    
    }
    return null;
  }

  /// Delete Shopping Item Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<Response> v1ShoppingItemsIdPhotoDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/items/{id}/photo'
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

  /// Delete Shopping Item Photo
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<RepoShoppingItemOut?> v1ShoppingItemsIdPhotoDelete(String id,) async {
    final response = await v1ShoppingItemsIdPhotoDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingItemOut',) as RepoShoppingItemOut;
    
    }
    return null;
  }

  /// Serve Shopping Item Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<Response> v1ShoppingItemsIdPhotoGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/items/{id}/photo'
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

  /// Serve Shopping Item Photo
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<void> v1ShoppingItemsIdPhotoGet(String id,) async {
    final response = await v1ShoppingItemsIdPhotoGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Upload Shopping Item Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  ///
  /// * [Object] v1RecipesStepsStepIdPhotoPostRequest (required):
  Future<Response> v1ShoppingItemsIdPhotoPostWithHttpInfo(String id, Object v1RecipesStepsStepIdPhotoPostRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/items/{id}/photo'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = v1RecipesStepsStepIdPhotoPostRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['multipart/form-data'];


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

  /// Upload Shopping Item Photo
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  ///
  /// * [Object] v1RecipesStepsStepIdPhotoPostRequest (required):
  Future<RepoShoppingItemOut?> v1ShoppingItemsIdPhotoPost(String id, Object v1RecipesStepsStepIdPhotoPostRequest,) async {
    final response = await v1ShoppingItemsIdPhotoPostWithHttpInfo(id, v1RecipesStepsStepIdPhotoPostRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingItemOut',) as RepoShoppingItemOut;
    
    }
    return null;
  }

  /// Create Shopping List from Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  Future<Response> v1ShoppingListsFromTemplateIdPostWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/from-template/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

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

  /// Create Shopping List from Template
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Template ID
  Future<RepoShoppingListOut?> v1ShoppingListsFromTemplateIdPost(String id,) async {
    final response = await v1ShoppingListsFromTemplateIdPostWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingListOut',) as RepoShoppingListOut;
    
    }
    return null;
  }

  /// Get All Shopping Lists
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///   Filter by status
  Future<Response> v1ShoppingListsGetWithHttpInfo({ String? status, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists';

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

  /// Get All Shopping Lists
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///   Filter by status
  Future<List<RepoShoppingListOut>?> v1ShoppingListsGet({ String? status, }) async {
    final response = await v1ShoppingListsGetWithHttpInfo( status: status, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoShoppingListOut>') as List)
        .cast<RepoShoppingListOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Archive Shopping List
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<Response> v1ShoppingListsIdArchivePatchWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}/archive'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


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

  /// Archive Shopping List
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<RepoShoppingListOut?> v1ShoppingListsIdArchivePatch(String id,) async {
    final response = await v1ShoppingListsIdArchivePatchWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingListOut',) as RepoShoppingListOut;
    
    }
    return null;
  }

  /// Complete Shopping List
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<Response> v1ShoppingListsIdCompletePatchWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}/complete'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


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

  /// Complete Shopping List
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<RepoShoppingListOut?> v1ShoppingListsIdCompletePatch(String id,) async {
    final response = await v1ShoppingListsIdCompletePatchWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingListOut',) as RepoShoppingListOut;
    
    }
    return null;
  }

  /// Delete Shopping List
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<Response> v1ShoppingListsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}'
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

  /// Delete Shopping List
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<void> v1ShoppingListsIdDelete(String id,) async {
    final response = await v1ShoppingListsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Shopping List
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<Response> v1ShoppingListsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}'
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

  /// Get Shopping List
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<RepoShoppingListOut?> v1ShoppingListsIdGet(String id,) async {
    final response = await v1ShoppingListsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingListOut',) as RepoShoppingListOut;
    
    }
    return null;
  }

  /// Get New Items Since Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<Response> v1ShoppingListsIdNewItemsGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}/new-items'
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

  /// Get New Items Since Template
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<List<RepoShoppingItemOut>?> v1ShoppingListsIdNewItemsGet(String id,) async {
    final response = await v1ShoppingListsIdNewItemsGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoShoppingItemOut>') as List)
        .cast<RepoShoppingItemOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Update Shopping List
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  ///
  /// * [RepoShoppingListUpdate] repoShoppingListUpdate (required):
  ///   Shopping List Data
  Future<Response> v1ShoppingListsIdPutWithHttpInfo(String id, RepoShoppingListUpdate repoShoppingListUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoShoppingListUpdate;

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

  /// Update Shopping List
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  ///
  /// * [RepoShoppingListUpdate] repoShoppingListUpdate (required):
  ///   Shopping List Data
  Future<RepoShoppingListOut?> v1ShoppingListsIdPut(String id, RepoShoppingListUpdate repoShoppingListUpdate,) async {
    final response = await v1ShoppingListsIdPutWithHttpInfo(id, repoShoppingListUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingListOut',) as RepoShoppingListOut;
    
    }
    return null;
  }

  /// Save Shopping List as Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  ///
  /// * [V1SaveAsTemplateRequest] v1SaveAsTemplateRequest (required):
  ///   Template Data
  Future<Response> v1ShoppingListsIdSaveAsTemplatePostWithHttpInfo(String id, V1SaveAsTemplateRequest v1SaveAsTemplateRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}/save-as-template'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = v1SaveAsTemplateRequest;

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

  /// Save Shopping List as Template
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  ///
  /// * [V1SaveAsTemplateRequest] v1SaveAsTemplateRequest (required):
  ///   Template Data
  Future<RepoShoppingListOut?> v1ShoppingListsIdSaveAsTemplatePost(String id, V1SaveAsTemplateRequest v1SaveAsTemplateRequest,) async {
    final response = await v1ShoppingListsIdSaveAsTemplatePostWithHttpInfo(id, v1SaveAsTemplateRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingListOut',) as RepoShoppingListOut;
    
    }
    return null;
  }

  /// Sync Items to Template
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  ///
  /// * [V1SyncItemsRequest] v1SyncItemsRequest (required):
  ///   Item IDs to sync
  Future<Response> v1ShoppingListsIdSyncItemsPatchWithHttpInfo(String id, V1SyncItemsRequest v1SyncItemsRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}/sync-items'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = v1SyncItemsRequest;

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

  /// Sync Items to Template
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  ///
  /// * [V1SyncItemsRequest] v1SyncItemsRequest (required):
  ///   Item IDs to sync
  Future<void> v1ShoppingListsIdSyncItemsPatch(String id, V1SyncItemsRequest v1SyncItemsRequest,) async {
    final response = await v1ShoppingListsIdSyncItemsPatchWithHttpInfo(id, v1SyncItemsRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Unlinked Shopping Items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<Response> v1ShoppingListsIdUnlinkedItemsGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{id}/unlinked-items'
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

  /// Get Unlinked Shopping Items
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping List ID
  Future<List<RepoShoppingItemOut>?> v1ShoppingListsIdUnlinkedItemsGet(String id,) async {
    final response = await v1ShoppingListsIdUnlinkedItemsGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoShoppingItemOut>') as List)
        .cast<RepoShoppingItemOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get All Shopping Items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] listId (required):
  ///   Shopping List ID
  ///
  /// * [String] storeId:
  ///   Filter by store ID
  Future<Response> v1ShoppingListsListIdItemsGetWithHttpInfo(String listId, { String? storeId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{list_id}/items'
      .replaceAll('{list_id}', listId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (storeId != null) {
      queryParams.addAll(_queryParams('', 'storeId', storeId));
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

  /// Get All Shopping Items
  ///
  /// Parameters:
  ///
  /// * [String] listId (required):
  ///   Shopping List ID
  ///
  /// * [String] storeId:
  ///   Filter by store ID
  Future<List<RepoShoppingItemOut>?> v1ShoppingListsListIdItemsGet(String listId, { String? storeId, }) async {
    final response = await v1ShoppingListsListIdItemsGetWithHttpInfo(listId,  storeId: storeId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoShoppingItemOut>') as List)
        .cast<RepoShoppingItemOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete Shopping Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<Response> v1ShoppingListsListIdItemsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{list_id}/items/{id}'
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

  /// Delete Shopping Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<void> v1ShoppingListsListIdItemsIdDelete(String id,) async {
    final response = await v1ShoppingListsListIdItemsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Shopping Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<Response> v1ShoppingListsListIdItemsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{list_id}/items/{id}'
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

  /// Get Shopping Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<RepoShoppingItemOut?> v1ShoppingListsListIdItemsIdGet(String id,) async {
    final response = await v1ShoppingListsListIdItemsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingItemOut',) as RepoShoppingItemOut;
    
    }
    return null;
  }

  /// Update Shopping Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  ///
  /// * [RepoShoppingItemUpdate] repoShoppingItemUpdate (required):
  ///   Shopping Item Data
  Future<Response> v1ShoppingListsListIdItemsIdPutWithHttpInfo(String id, RepoShoppingItemUpdate repoShoppingItemUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{list_id}/items/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoShoppingItemUpdate;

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

  /// Update Shopping Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  ///
  /// * [RepoShoppingItemUpdate] repoShoppingItemUpdate (required):
  ///   Shopping Item Data
  Future<RepoShoppingItemOut?> v1ShoppingListsListIdItemsIdPut(String id, RepoShoppingItemUpdate repoShoppingItemUpdate,) async {
    final response = await v1ShoppingListsListIdItemsIdPutWithHttpInfo(id, repoShoppingItemUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingItemOut',) as RepoShoppingItemOut;
    
    }
    return null;
  }

  /// Toggle Shopping Item Checked
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<Response> v1ShoppingListsListIdItemsIdTogglePatchWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{list_id}/items/{id}/toggle'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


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

  /// Toggle Shopping Item Checked
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Shopping Item ID
  Future<RepoShoppingItemOut?> v1ShoppingListsListIdItemsIdTogglePatch(String id,) async {
    final response = await v1ShoppingListsListIdItemsIdTogglePatchWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingItemOut',) as RepoShoppingItemOut;
    
    }
    return null;
  }

  /// Create Shopping Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] listId (required):
  ///   Shopping List ID
  ///
  /// * [RepoShoppingItemCreate] repoShoppingItemCreate (required):
  ///   Shopping Item Data
  Future<Response> v1ShoppingListsListIdItemsPostWithHttpInfo(String listId, RepoShoppingItemCreate repoShoppingItemCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists/{list_id}/items'
      .replaceAll('{list_id}', listId);

    // ignore: prefer_final_locals
    Object? postBody = repoShoppingItemCreate;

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

  /// Create Shopping Item
  ///
  /// Parameters:
  ///
  /// * [String] listId (required):
  ///   Shopping List ID
  ///
  /// * [RepoShoppingItemCreate] repoShoppingItemCreate (required):
  ///   Shopping Item Data
  Future<RepoShoppingItemOut?> v1ShoppingListsListIdItemsPost(String listId, RepoShoppingItemCreate repoShoppingItemCreate,) async {
    final response = await v1ShoppingListsListIdItemsPostWithHttpInfo(listId, repoShoppingItemCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingItemOut',) as RepoShoppingItemOut;
    
    }
    return null;
  }

  /// Create Shopping List
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoShoppingListCreate] repoShoppingListCreate (required):
  ///   Shopping List Data
  Future<Response> v1ShoppingListsPostWithHttpInfo(RepoShoppingListCreate repoShoppingListCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/lists';

    // ignore: prefer_final_locals
    Object? postBody = repoShoppingListCreate;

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

  /// Create Shopping List
  ///
  /// Parameters:
  ///
  /// * [RepoShoppingListCreate] repoShoppingListCreate (required):
  ///   Shopping List Data
  Future<RepoShoppingListOut?> v1ShoppingListsPost(RepoShoppingListCreate repoShoppingListCreate,) async {
    final response = await v1ShoppingListsPostWithHttpInfo(repoShoppingListCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoShoppingListOut',) as RepoShoppingListOut;
    
    }
    return null;
  }

  /// Get Shopping Price History
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] foodItemId:
  ///   Filter by food item ID
  ///
  /// * [String] suppliesItemId:
  ///   Filter by supplies item ID
  ///
  /// * [String] storeId:
  ///   Filter by store ID
  Future<Response> v1ShoppingPriceHistoryGetWithHttpInfo({ String? foodItemId, String? suppliesItemId, String? storeId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/price-history';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (foodItemId != null) {
      queryParams.addAll(_queryParams('', 'foodItemId', foodItemId));
    }
    if (suppliesItemId != null) {
      queryParams.addAll(_queryParams('', 'suppliesItemId', suppliesItemId));
    }
    if (storeId != null) {
      queryParams.addAll(_queryParams('', 'storeId', storeId));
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

  /// Get Shopping Price History
  ///
  /// Parameters:
  ///
  /// * [String] foodItemId:
  ///   Filter by food item ID
  ///
  /// * [String] suppliesItemId:
  ///   Filter by supplies item ID
  ///
  /// * [String] storeId:
  ///   Filter by store ID
  Future<List<RepoShoppingPriceHistoryOut>?> v1ShoppingPriceHistoryGet({ String? foodItemId, String? suppliesItemId, String? storeId, }) async {
    final response = await v1ShoppingPriceHistoryGetWithHttpInfo( foodItemId: foodItemId, suppliesItemId: suppliesItemId, storeId: storeId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoShoppingPriceHistoryOut>') as List)
        .cast<RepoShoppingPriceHistoryOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get All Stores
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ShoppingStoresGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/stores';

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

  /// Get All Stores
  Future<List<RepoStoreOut>?> v1ShoppingStoresGet() async {
    final response = await v1ShoppingStoresGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoStoreOut>') as List)
        .cast<RepoStoreOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete Store
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Store ID
  Future<Response> v1ShoppingStoresIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/stores/{id}'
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

  /// Delete Store
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Store ID
  Future<void> v1ShoppingStoresIdDelete(String id,) async {
    final response = await v1ShoppingStoresIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Store
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Store ID
  Future<Response> v1ShoppingStoresIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/stores/{id}'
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

  /// Get Store
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Store ID
  Future<RepoStoreOut?> v1ShoppingStoresIdGet(String id,) async {
    final response = await v1ShoppingStoresIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoStoreOut',) as RepoStoreOut;
    
    }
    return null;
  }

  /// Update Store
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Store ID
  ///
  /// * [RepoStoreUpdate] repoStoreUpdate (required):
  ///   Store Data
  Future<Response> v1ShoppingStoresIdPutWithHttpInfo(String id, RepoStoreUpdate repoStoreUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/stores/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoStoreUpdate;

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

  /// Update Store
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Store ID
  ///
  /// * [RepoStoreUpdate] repoStoreUpdate (required):
  ///   Store Data
  Future<RepoStoreOut?> v1ShoppingStoresIdPut(String id, RepoStoreUpdate repoStoreUpdate,) async {
    final response = await v1ShoppingStoresIdPutWithHttpInfo(id, repoStoreUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoStoreOut',) as RepoStoreOut;
    
    }
    return null;
  }

  /// Create Store
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoStoreCreate] repoStoreCreate (required):
  ///   Store Data
  Future<Response> v1ShoppingStoresPostWithHttpInfo(RepoStoreCreate repoStoreCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/shopping/stores';

    // ignore: prefer_final_locals
    Object? postBody = repoStoreCreate;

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

  /// Create Store
  ///
  /// Parameters:
  ///
  /// * [RepoStoreCreate] repoStoreCreate (required):
  ///   Store Data
  Future<RepoStoreOut?> v1ShoppingStoresPost(RepoStoreCreate repoStoreCreate,) async {
    final response = await v1ShoppingStoresPostWithHttpInfo(repoStoreCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoStoreOut',) as RepoStoreOut;
    
    }
    return null;
  }
}
