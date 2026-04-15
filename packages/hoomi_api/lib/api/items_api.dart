//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ItemsApi {
  ItemsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get Item by Asset ID
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Asset ID
  Future<Response> v1AssetsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/assets/{id}'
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

  /// Get Item by Asset ID
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Asset ID
  Future<RepoPaginationResultRepoItemSummary?> v1AssetsIdGet(String id,) async {
    final response = await v1AssetsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoPaginationResultRepoItemSummary',) as RepoPaginationResultRepoItemSummary;
    
    }
    return null;
  }

  /// Bulk Edit Items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1ItemBulkEditRequest] v1ItemBulkEditRequest (required):
  ///   Bulk Edit Data
  Future<Response> v1ItemsBulkEditPostWithHttpInfo(V1ItemBulkEditRequest v1ItemBulkEditRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/bulk-edit';

    // ignore: prefer_final_locals
    Object? postBody = v1ItemBulkEditRequest;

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

  /// Bulk Edit Items
  ///
  /// Parameters:
  ///
  /// * [V1ItemBulkEditRequest] v1ItemBulkEditRequest (required):
  ///   Bulk Edit Data
  Future<V1ItemBulkEditResult?> v1ItemsBulkEditPost(V1ItemBulkEditRequest v1ItemBulkEditRequest,) async {
    final response = await v1ItemsBulkEditPostWithHttpInfo(v1ItemBulkEditRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ItemBulkEditResult',) as V1ItemBulkEditResult;
    
    }
    return null;
  }

  /// Export Items
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ItemsExportGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/export';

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

  /// Export Items
  Future<String?> v1ItemsExportGet() async {
    final response = await v1ItemsExportGetWithHttpInfo();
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

  /// Get All Custom Field Names
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ItemsFieldsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/fields';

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

  /// Get All Custom Field Names
  Future<List<String>?> v1ItemsFieldsGet() async {
    final response = await v1ItemsFieldsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<String>') as List)
        .cast<String>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get All Custom Field Values
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ItemsFieldsValuesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/fields/values';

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

  /// Get All Custom Field Values
  Future<List<String>?> v1ItemsFieldsValuesGet() async {
    final response = await v1ItemsFieldsValuesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<String>') as List)
        .cast<String>()
        .toList(growable: false);

    }
    return null;
  }

  /// Query All Items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///   search string
  ///
  /// * [int] page:
  ///   page number
  ///
  /// * [int] pageSize:
  ///   items per page
  ///
  /// * [List<String>] tags:
  ///   tags Ids
  ///
  /// * [List<String>] locations:
  ///   location Ids
  ///
  /// * [List<String>] parentIds:
  ///   parent Ids
  Future<Response> v1ItemsGetWithHttpInfo({ String? q, int? page, int? pageSize, List<String>? tags, List<String>? locations, List<String>? parentIds, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (pageSize != null) {
      queryParams.addAll(_queryParams('', 'pageSize', pageSize));
    }
    if (tags != null) {
      queryParams.addAll(_queryParams('multi', 'tags', tags));
    }
    if (locations != null) {
      queryParams.addAll(_queryParams('multi', 'locations', locations));
    }
    if (parentIds != null) {
      queryParams.addAll(_queryParams('multi', 'parentIds', parentIds));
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

  /// Query All Items
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///   search string
  ///
  /// * [int] page:
  ///   page number
  ///
  /// * [int] pageSize:
  ///   items per page
  ///
  /// * [List<String>] tags:
  ///   tags Ids
  ///
  /// * [List<String>] locations:
  ///   location Ids
  ///
  /// * [List<String>] parentIds:
  ///   parent Ids
  Future<RepoPaginationResultRepoItemSummary?> v1ItemsGet({ String? q, int? page, int? pageSize, List<String>? tags, List<String>? locations, List<String>? parentIds, }) async {
    final response = await v1ItemsGetWithHttpInfo( q: q, page: page, pageSize: pageSize, tags: tags, locations: locations, parentIds: parentIds, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoPaginationResultRepoItemSummary',) as RepoPaginationResultRepoItemSummary;
    
    }
    return null;
  }

  /// Get Item Activity Log
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] eventType:
  ///   Filter by event type (e.g. move, field_change, condition_change, created)
  ///
  /// * [int] page:
  ///   Page number (default 1)
  ///
  /// * [int] pageSize:
  ///   Page size (default 25)
  Future<Response> v1ItemsIdActivityGetWithHttpInfo(String id, { String? eventType, int? page, int? pageSize, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/activity'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (eventType != null) {
      queryParams.addAll(_queryParams('', 'eventType', eventType));
    }
    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (pageSize != null) {
      queryParams.addAll(_queryParams('', 'pageSize', pageSize));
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

  /// Get Item Activity Log
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] eventType:
  ///   Filter by event type (e.g. move, field_change, condition_change, created)
  ///
  /// * [int] page:
  ///   Page number (default 1)
  ///
  /// * [int] pageSize:
  ///   Page size (default 25)
  Future<RepoPaginationResultRepoActivityLogOut?> v1ItemsIdActivityGet(String id, { String? eventType, int? page, int? pageSize, }) async {
    final response = await v1ItemsIdActivityGetWithHttpInfo(id,  eventType: eventType, page: page, pageSize: pageSize, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoPaginationResultRepoActivityLogOut',) as RepoPaginationResultRepoActivityLogOut;
    
    }
    return null;
  }

  /// Delete Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<Response> v1ItemsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}'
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

  /// Delete Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<void> v1ItemsIdDelete(String id,) async {
    final response = await v1ItemsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Duplicate Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoDuplicateOptions] repoDuplicateOptions (required):
  ///   Duplicate Options
  Future<Response> v1ItemsIdDuplicatePostWithHttpInfo(String id, RepoDuplicateOptions repoDuplicateOptions,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/duplicate'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoDuplicateOptions;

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

  /// Duplicate Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoDuplicateOptions] repoDuplicateOptions (required):
  ///   Duplicate Options
  Future<RepoItemOut?> v1ItemsIdDuplicatePost(String id, RepoDuplicateOptions repoDuplicateOptions,) async {
    final response = await v1ItemsIdDuplicatePostWithHttpInfo(id, repoDuplicateOptions,);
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

  /// Get Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<Response> v1ItemsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}'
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

  /// Get Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<RepoItemOut?> v1ItemsIdGet(String id,) async {
    final response = await v1ItemsIdGetWithHttpInfo(id,);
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

  /// Update Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoItemPatch] repoItemPatch (required):
  ///   Item Data
  Future<Response> v1ItemsIdPatchWithHttpInfo(String id, RepoItemPatch repoItemPatch,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoItemPatch;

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

  /// Update Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoItemPatch] repoItemPatch (required):
  ///   Item Data
  Future<RepoItemOut?> v1ItemsIdPatch(String id, RepoItemPatch repoItemPatch,) async {
    final response = await v1ItemsIdPatchWithHttpInfo(id, repoItemPatch,);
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

  /// Get the full path of an item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<Response> v1ItemsIdPathGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/path'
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

  /// Get the full path of an item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<List<RepoItemPath>?> v1ItemsIdPathGet(String id,) async {
    final response = await v1ItemsIdPathGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoItemPath>') as List)
        .cast<RepoItemPath>()
        .toList(growable: false);

    }
    return null;
  }

  /// Update Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoItemUpdate] repoItemUpdate (required):
  ///   Item Data
  Future<Response> v1ItemsIdPutWithHttpInfo(String id, RepoItemUpdate repoItemUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoItemUpdate;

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

  /// Update Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [RepoItemUpdate] repoItemUpdate (required):
  ///   Item Data
  Future<RepoItemOut?> v1ItemsIdPut(String id, RepoItemUpdate repoItemUpdate,) async {
    final response = await v1ItemsIdPutWithHttpInfo(id, repoItemUpdate,);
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

  /// Get QR Code for Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<Response> v1ItemsIdQrcodeGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/qrcode'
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

  /// Get QR Code for Item
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  Future<String?> v1ItemsIdQrcodeGet(String id,) async {
    final response = await v1ItemsIdQrcodeGetWithHttpInfo(id,);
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

  /// Import Items
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] csv (required):
  ///   Image to upload
  Future<Response> v1ItemsImportPostWithHttpInfo(MultipartFile csv,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/import';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['multipart/form-data'];

    bool hasFields = false;
    final mp = MultipartRequest('POST', Uri.parse(path));
    if (csv != null) {
      hasFields = true;
      mp.fields[r'csv'] = csv.field;
      mp.files.add(csv);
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

  /// Import Items
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] csv (required):
  ///   Image to upload
  Future<void> v1ItemsImportPost(MultipartFile csv,) async {
    final response = await v1ItemsImportPostWithHttpInfo(csv,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Create Item
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoItemCreate] repoItemCreate (required):
  ///   Item Data
  Future<Response> v1ItemsPostWithHttpInfo(RepoItemCreate repoItemCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items';

    // ignore: prefer_final_locals
    Object? postBody = repoItemCreate;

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

  /// Create Item
  ///
  /// Parameters:
  ///
  /// * [RepoItemCreate] repoItemCreate (required):
  ///   Item Data
  Future<RepoItemSummary?> v1ItemsPost(RepoItemCreate repoItemCreate,) async {
    final response = await v1ItemsPostWithHttpInfo(repoItemCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoItemSummary',) as RepoItemSummary;
    
    }
    return null;
  }

  /// Get Asset label
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Asset ID
  ///
  /// * [bool] print:
  ///   Print this label, defaults to false
  Future<Response> v1LabelmakerAssetsIdGetWithHttpInfo(String id, { bool? print, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/labelmaker/assets/{id}'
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

  /// Get Asset label
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Asset ID
  ///
  /// * [bool] print:
  ///   Print this label, defaults to false
  Future<String?> v1LabelmakerAssetsIdGet(String id, { bool? print, }) async {
    final response = await v1LabelmakerAssetsIdGetWithHttpInfo(id,  print: print, );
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

  /// Get Item label
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [bool] print:
  ///   Print this label, defaults to false
  Future<Response> v1LabelmakerItemIdGetWithHttpInfo(String id, { bool? print, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/labelmaker/item/{id}'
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

  /// Get Item label
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [bool] print:
  ///   Print this label, defaults to false
  Future<String?> v1LabelmakerItemIdGet(String id, { bool? print, }) async {
    final response = await v1LabelmakerItemIdGetWithHttpInfo(id,  print: print, );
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

  /// Search EAN from Barcode
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] data:
  ///   barcode to be searched
  Future<Response> v1ProductsSearchFromBarcodeGetWithHttpInfo({ String? data, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/products/search-from-barcode';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (data != null) {
      queryParams.addAll(_queryParams('', 'data', data));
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

  /// Search EAN from Barcode
  ///
  /// Parameters:
  ///
  /// * [String] data:
  ///   barcode to be searched
  Future<List<RepoBarcodeProduct>?> v1ProductsSearchFromBarcodeGet({ String? data, }) async {
    final response = await v1ProductsSearchFromBarcodeGetWithHttpInfo( data: data, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoBarcodeProduct>') as List)
        .cast<RepoBarcodeProduct>()
        .toList(growable: false);

    }
    return null;
  }

  /// Create QR Code
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] data:
  ///   data to be encoded into qrcode
  Future<Response> v1QrcodeGetWithHttpInfo({ String? data, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/qrcode';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (data != null) {
      queryParams.addAll(_queryParams('', 'data', data));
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

  /// Create QR Code
  ///
  /// Parameters:
  ///
  /// * [String] data:
  ///   data to be encoded into qrcode
  Future<String?> v1QrcodeGet({ String? data, }) async {
    final response = await v1QrcodeGetWithHttpInfo( data: data, );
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
}
