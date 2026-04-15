//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class RecipesApi {
  RecipesApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get All Recipes
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] categoryId:
  ///   Filter by category ID
  Future<Response> v1RecipesGetWithHttpInfo({ String? categoryId, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (categoryId != null) {
      queryParams.addAll(_queryParams('', 'categoryId', categoryId));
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

  /// Get All Recipes
  ///
  /// Parameters:
  ///
  /// * [String] categoryId:
  ///   Filter by category ID
  Future<List<RepoRecipeOut>?> v1RecipesGet({ String? categoryId, }) async {
    final response = await v1RecipesGetWithHttpInfo( categoryId: categoryId, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoRecipeOut>') as List)
        .cast<RepoRecipeOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Add Recipe Ingredients to Shopping List
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [V1AddToListRequest] v1AddToListRequest (required):
  ///   Add to List Request
  Future<Response> v1RecipesIdAddToListPostWithHttpInfo(String id, V1AddToListRequest v1AddToListRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/add-to-list'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = v1AddToListRequest;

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

  /// Add Recipe Ingredients to Shopping List
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [V1AddToListRequest] v1AddToListRequest (required):
  ///   Add to List Request
  Future<V1AddToListResponse?> v1RecipesIdAddToListPost(String id, V1AddToListRequest v1AddToListRequest,) async {
    final response = await v1RecipesIdAddToListPostWithHttpInfo(id, v1AddToListRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1AddToListResponse',) as V1AddToListResponse;
    
    }
    return null;
  }

  /// Delete Recipe
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<Response> v1RecipesIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}'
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

  /// Delete Recipe
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<void> v1RecipesIdDelete(String id,) async {
    final response = await v1RecipesIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Toggle Recipe Favorite
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<Response> v1RecipesIdFavoritePatchWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/favorite'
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

  /// Toggle Recipe Favorite
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<RepoRecipeOut?> v1RecipesIdFavoritePatch(String id,) async {
    final response = await v1RecipesIdFavoritePatchWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeOut',) as RepoRecipeOut;
    
    }
    return null;
  }

  /// Get Recipe
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<Response> v1RecipesIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}'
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

  /// Get Recipe
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<RepoRecipeOut?> v1RecipesIdGet(String id,) async {
    final response = await v1RecipesIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeOut',) as RepoRecipeOut;
    
    }
    return null;
  }

  /// Create Recipe Ingredient
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [RepoRecipeIngredientCreate] repoRecipeIngredientCreate (required):
  ///   Ingredient Data
  Future<Response> v1RecipesIdIngredientsPostWithHttpInfo(String id, RepoRecipeIngredientCreate repoRecipeIngredientCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/ingredients'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoRecipeIngredientCreate;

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

  /// Create Recipe Ingredient
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [RepoRecipeIngredientCreate] repoRecipeIngredientCreate (required):
  ///   Ingredient Data
  Future<RepoRecipeIngredientOut?> v1RecipesIdIngredientsPost(String id, RepoRecipeIngredientCreate repoRecipeIngredientCreate,) async {
    final response = await v1RecipesIdIngredientsPostWithHttpInfo(id, repoRecipeIngredientCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeIngredientOut',) as RepoRecipeIngredientOut;
    
    }
    return null;
  }

  /// Remove Related Recipe Link
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [String] targetId (required):
  ///   Target Recipe ID
  Future<Response> v1RecipesIdLinksTargetIdDeleteWithHttpInfo(String id, String targetId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/links/{targetId}'
      .replaceAll('{id}', id)
      .replaceAll('{targetId}', targetId);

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

  /// Remove Related Recipe Link
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [String] targetId (required):
  ///   Target Recipe ID
  Future<void> v1RecipesIdLinksTargetIdDelete(String id, String targetId,) async {
    final response = await v1RecipesIdLinksTargetIdDeleteWithHttpInfo(id, targetId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Add Related Recipe Link
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [String] targetId (required):
  ///   Target Recipe ID
  Future<Response> v1RecipesIdLinksTargetIdPostWithHttpInfo(String id, String targetId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/links/{targetId}'
      .replaceAll('{id}', id)
      .replaceAll('{targetId}', targetId);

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

  /// Add Related Recipe Link
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [String] targetId (required):
  ///   Target Recipe ID
  Future<void> v1RecipesIdLinksTargetIdPost(String id, String targetId,) async {
    final response = await v1RecipesIdLinksTargetIdPostWithHttpInfo(id, targetId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Delete Recipe Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<Response> v1RecipesIdPhotoDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/photo'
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

  /// Delete Recipe Photo
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<void> v1RecipesIdPhotoDelete(String id,) async {
    final response = await v1RecipesIdPhotoDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Serve Recipe Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<Response> v1RecipesIdPhotoGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/photo'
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

  /// Serve Recipe Photo
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<void> v1RecipesIdPhotoGet(String id,) async {
    final response = await v1RecipesIdPhotoGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Upload Recipe Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [Object] v1RecipesStepsStepIdPhotoPostRequest (required):
  Future<Response> v1RecipesIdPhotoPostWithHttpInfo(String id, Object v1RecipesStepsStepIdPhotoPostRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/photo'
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

  /// Upload Recipe Photo
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [Object] v1RecipesStepsStepIdPhotoPostRequest (required):
  Future<RepoRecipeOut?> v1RecipesIdPhotoPost(String id, Object v1RecipesStepsStepIdPhotoPostRequest,) async {
    final response = await v1RecipesIdPhotoPostWithHttpInfo(id, v1RecipesStepsStepIdPhotoPostRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeOut',) as RepoRecipeOut;
    
    }
    return null;
  }

  /// List Recipe Gallery Photos
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<Response> v1RecipesIdPhotosGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/photos'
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

  /// List Recipe Gallery Photos
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<List<RepoRecipePhotoOut>?> v1RecipesIdPhotosGet(String id,) async {
    final response = await v1RecipesIdPhotosGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoRecipePhotoOut>') as List)
        .cast<RepoRecipePhotoOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Upload Recipe Gallery Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [MultipartFile] file (required):
  ///   Photo image file
  ///
  /// * [String] caption:
  ///   Photo caption
  Future<Response> v1RecipesIdPhotosPostWithHttpInfo(String id, MultipartFile file, { String? caption, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/photos'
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
    if (caption != null) {
      hasFields = true;
      mp.fields[r'caption'] = parameterToString(caption);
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

  /// Upload Recipe Gallery Photo
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [MultipartFile] file (required):
  ///   Photo image file
  ///
  /// * [String] caption:
  ///   Photo caption
  Future<RepoRecipePhotoOut?> v1RecipesIdPhotosPost(String id, MultipartFile file, { String? caption, }) async {
    final response = await v1RecipesIdPhotosPostWithHttpInfo(id, file,  caption: caption, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipePhotoOut',) as RepoRecipePhotoOut;
    
    }
    return null;
  }

  /// Reorder Recipe Gallery Photos
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [V1ReorderPhotosRequest] v1ReorderPhotosRequest (required):
  ///   Ordered Photo IDs
  Future<Response> v1RecipesIdPhotosReorderPutWithHttpInfo(String id, V1ReorderPhotosRequest v1ReorderPhotosRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/photos/reorder'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = v1ReorderPhotosRequest;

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

  /// Reorder Recipe Gallery Photos
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [V1ReorderPhotosRequest] v1ReorderPhotosRequest (required):
  ///   Ordered Photo IDs
  Future<void> v1RecipesIdPhotosReorderPut(String id, V1ReorderPhotosRequest v1ReorderPhotosRequest,) async {
    final response = await v1RecipesIdPhotosReorderPutWithHttpInfo(id, v1ReorderPhotosRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Recipe
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [RepoRecipeUpdate] repoRecipeUpdate (required):
  ///   Recipe Data
  Future<Response> v1RecipesIdPutWithHttpInfo(String id, RepoRecipeUpdate repoRecipeUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoRecipeUpdate;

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

  /// Update Recipe
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [RepoRecipeUpdate] repoRecipeUpdate (required):
  ///   Recipe Data
  Future<RepoRecipeOut?> v1RecipesIdPut(String id, RepoRecipeUpdate repoRecipeUpdate,) async {
    final response = await v1RecipesIdPutWithHttpInfo(id, repoRecipeUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeOut',) as RepoRecipeOut;
    
    }
    return null;
  }

  /// Get All Steps for a Recipe
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<Response> v1RecipesIdStepsGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/steps'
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

  /// Get All Steps for a Recipe
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  Future<List<RepoRecipeStepOut>?> v1RecipesIdStepsGet(String id,) async {
    final response = await v1RecipesIdStepsGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoRecipeStepOut>') as List)
        .cast<RepoRecipeStepOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Create Recipe Step
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [RepoRecipeStepCreate] repoRecipeStepCreate (required):
  ///   Step Data
  Future<Response> v1RecipesIdStepsPostWithHttpInfo(String id, RepoRecipeStepCreate repoRecipeStepCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/steps'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoRecipeStepCreate;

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

  /// Create Recipe Step
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [RepoRecipeStepCreate] repoRecipeStepCreate (required):
  ///   Step Data
  Future<RepoRecipeStepOut?> v1RecipesIdStepsPost(String id, RepoRecipeStepCreate repoRecipeStepCreate,) async {
    final response = await v1RecipesIdStepsPostWithHttpInfo(id, repoRecipeStepCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeStepOut',) as RepoRecipeStepOut;
    
    }
    return null;
  }

  /// Reorder Recipe Steps
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [V1ReorderStepsRequest] v1ReorderStepsRequest (required):
  ///   Ordered Step IDs
  Future<Response> v1RecipesIdStepsReorderPutWithHttpInfo(String id, V1ReorderStepsRequest v1ReorderStepsRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/steps/reorder'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = v1ReorderStepsRequest;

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

  /// Reorder Recipe Steps
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [V1ReorderStepsRequest] v1ReorderStepsRequest (required):
  ///   Ordered Step IDs
  Future<void> v1RecipesIdStepsReorderPut(String id, V1ReorderStepsRequest v1ReorderStepsRequest,) async {
    final response = await v1RecipesIdStepsReorderPutWithHttpInfo(id, v1ReorderStepsRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Remove Tag from Recipe
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [String] tagId (required):
  ///   Tag ID
  Future<Response> v1RecipesIdTagsTagIdDeleteWithHttpInfo(String id, String tagId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/tags/{tagId}'
      .replaceAll('{id}', id)
      .replaceAll('{tagId}', tagId);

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

  /// Remove Tag from Recipe
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [String] tagId (required):
  ///   Tag ID
  Future<void> v1RecipesIdTagsTagIdDelete(String id, String tagId,) async {
    final response = await v1RecipesIdTagsTagIdDeleteWithHttpInfo(id, tagId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Add Tag to Recipe
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [String] tagId (required):
  ///   Tag ID
  Future<Response> v1RecipesIdTagsTagIdPostWithHttpInfo(String id, String tagId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/{id}/tags/{tagId}'
      .replaceAll('{id}', id)
      .replaceAll('{tagId}', tagId);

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

  /// Add Tag to Recipe
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Recipe ID
  ///
  /// * [String] tagId (required):
  ///   Tag ID
  Future<void> v1RecipesIdTagsTagIdPost(String id, String tagId,) async {
    final response = await v1RecipesIdTagsTagIdPostWithHttpInfo(id, tagId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Delete Recipe Ingredient
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ingredientId (required):
  ///   Ingredient ID
  Future<Response> v1RecipesIngredientsIngredientIdDeleteWithHttpInfo(String ingredientId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/ingredients/{ingredientId}'
      .replaceAll('{ingredientId}', ingredientId);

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

  /// Delete Recipe Ingredient
  ///
  /// Parameters:
  ///
  /// * [String] ingredientId (required):
  ///   Ingredient ID
  Future<void> v1RecipesIngredientsIngredientIdDelete(String ingredientId,) async {
    final response = await v1RecipesIngredientsIngredientIdDeleteWithHttpInfo(ingredientId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Recipe Ingredient
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ingredientId (required):
  ///   Ingredient ID
  ///
  /// * [RepoRecipeIngredientUpdate] repoRecipeIngredientUpdate (required):
  ///   Ingredient Data
  Future<Response> v1RecipesIngredientsIngredientIdPutWithHttpInfo(String ingredientId, RepoRecipeIngredientUpdate repoRecipeIngredientUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/ingredients/{ingredientId}'
      .replaceAll('{ingredientId}', ingredientId);

    // ignore: prefer_final_locals
    Object? postBody = repoRecipeIngredientUpdate;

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

  /// Update Recipe Ingredient
  ///
  /// Parameters:
  ///
  /// * [String] ingredientId (required):
  ///   Ingredient ID
  ///
  /// * [RepoRecipeIngredientUpdate] repoRecipeIngredientUpdate (required):
  ///   Ingredient Data
  Future<RepoRecipeIngredientOut?> v1RecipesIngredientsIngredientIdPut(String ingredientId, RepoRecipeIngredientUpdate repoRecipeIngredientUpdate,) async {
    final response = await v1RecipesIngredientsIngredientIdPutWithHttpInfo(ingredientId, repoRecipeIngredientUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeIngredientOut',) as RepoRecipeIngredientOut;
    
    }
    return null;
  }

  /// Set Recipe Gallery Photo as Cover
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] photoId (required):
  ///   Photo ID
  Future<Response> v1RecipesPhotosPhotoIdCoverPutWithHttpInfo(String photoId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/photos/{photoId}/cover'
      .replaceAll('{photoId}', photoId);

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

  /// Set Recipe Gallery Photo as Cover
  ///
  /// Parameters:
  ///
  /// * [String] photoId (required):
  ///   Photo ID
  Future<void> v1RecipesPhotosPhotoIdCoverPut(String photoId,) async {
    final response = await v1RecipesPhotosPhotoIdCoverPutWithHttpInfo(photoId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Delete Recipe Gallery Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] photoId (required):
  ///   Photo ID
  Future<Response> v1RecipesPhotosPhotoIdDeleteWithHttpInfo(String photoId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/photos/{photoId}'
      .replaceAll('{photoId}', photoId);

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

  /// Delete Recipe Gallery Photo
  ///
  /// Parameters:
  ///
  /// * [String] photoId (required):
  ///   Photo ID
  Future<void> v1RecipesPhotosPhotoIdDelete(String photoId,) async {
    final response = await v1RecipesPhotosPhotoIdDeleteWithHttpInfo(photoId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Serve Recipe Gallery Photo File
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] photoId (required):
  ///   Photo ID
  Future<Response> v1RecipesPhotosPhotoIdFileGetWithHttpInfo(String photoId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/photos/{photoId}/file'
      .replaceAll('{photoId}', photoId);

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

  /// Serve Recipe Gallery Photo File
  ///
  /// Parameters:
  ///
  /// * [String] photoId (required):
  ///   Photo ID
  Future<void> v1RecipesPhotosPhotoIdFileGet(String photoId,) async {
    final response = await v1RecipesPhotosPhotoIdFileGetWithHttpInfo(photoId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Recipe Gallery Photo Caption
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] photoId (required):
  ///   Photo ID
  ///
  /// * [V1UpdateGalleryPhotoRequest] v1UpdateGalleryPhotoRequest (required):
  ///   Caption
  Future<Response> v1RecipesPhotosPhotoIdPutWithHttpInfo(String photoId, V1UpdateGalleryPhotoRequest v1UpdateGalleryPhotoRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/photos/{photoId}'
      .replaceAll('{photoId}', photoId);

    // ignore: prefer_final_locals
    Object? postBody = v1UpdateGalleryPhotoRequest;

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

  /// Update Recipe Gallery Photo Caption
  ///
  /// Parameters:
  ///
  /// * [String] photoId (required):
  ///   Photo ID
  ///
  /// * [V1UpdateGalleryPhotoRequest] v1UpdateGalleryPhotoRequest (required):
  ///   Caption
  Future<RepoRecipePhotoOut?> v1RecipesPhotosPhotoIdPut(String photoId, V1UpdateGalleryPhotoRequest v1UpdateGalleryPhotoRequest,) async {
    final response = await v1RecipesPhotosPhotoIdPutWithHttpInfo(photoId, v1UpdateGalleryPhotoRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipePhotoOut',) as RepoRecipePhotoOut;
    
    }
    return null;
  }

  /// Create Recipe
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoRecipeCreate] repoRecipeCreate (required):
  ///   Recipe Data
  Future<Response> v1RecipesPostWithHttpInfo(RepoRecipeCreate repoRecipeCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes';

    // ignore: prefer_final_locals
    Object? postBody = repoRecipeCreate;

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

  /// Create Recipe
  ///
  /// Parameters:
  ///
  /// * [RepoRecipeCreate] repoRecipeCreate (required):
  ///   Recipe Data
  Future<RepoRecipeOut?> v1RecipesPost(RepoRecipeCreate repoRecipeCreate,) async {
    final response = await v1RecipesPostWithHttpInfo(repoRecipeCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeOut',) as RepoRecipeOut;
    
    }
    return null;
  }

  /// Delete Recipe Step
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  Future<Response> v1RecipesStepsStepIdDeleteWithHttpInfo(String stepId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/steps/{stepId}'
      .replaceAll('{stepId}', stepId);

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

  /// Delete Recipe Step
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  Future<void> v1RecipesStepsStepIdDelete(String stepId,) async {
    final response = await v1RecipesStepsStepIdDeleteWithHttpInfo(stepId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Delete Recipe Step Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  Future<Response> v1RecipesStepsStepIdPhotoDeleteWithHttpInfo(String stepId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/steps/{stepId}/photo'
      .replaceAll('{stepId}', stepId);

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

  /// Delete Recipe Step Photo
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  Future<void> v1RecipesStepsStepIdPhotoDelete(String stepId,) async {
    final response = await v1RecipesStepsStepIdPhotoDeleteWithHttpInfo(stepId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Serve Recipe Step Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  Future<Response> v1RecipesStepsStepIdPhotoGetWithHttpInfo(String stepId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/steps/{stepId}/photo'
      .replaceAll('{stepId}', stepId);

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

  /// Serve Recipe Step Photo
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  Future<void> v1RecipesStepsStepIdPhotoGet(String stepId,) async {
    final response = await v1RecipesStepsStepIdPhotoGetWithHttpInfo(stepId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Upload Recipe Step Photo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  ///
  /// * [Object] v1RecipesStepsStepIdPhotoPostRequest (required):
  Future<Response> v1RecipesStepsStepIdPhotoPostWithHttpInfo(String stepId, Object v1RecipesStepsStepIdPhotoPostRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/steps/{stepId}/photo'
      .replaceAll('{stepId}', stepId);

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

  /// Upload Recipe Step Photo
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  ///
  /// * [Object] v1RecipesStepsStepIdPhotoPostRequest (required):
  Future<RepoRecipeStepOut?> v1RecipesStepsStepIdPhotoPost(String stepId, Object v1RecipesStepsStepIdPhotoPostRequest,) async {
    final response = await v1RecipesStepsStepIdPhotoPostWithHttpInfo(stepId, v1RecipesStepsStepIdPhotoPostRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeStepOut',) as RepoRecipeStepOut;
    
    }
    return null;
  }

  /// Update Recipe Step
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  ///
  /// * [RepoRecipeStepUpdate] repoRecipeStepUpdate (required):
  ///   Step Data
  Future<Response> v1RecipesStepsStepIdPutWithHttpInfo(String stepId, RepoRecipeStepUpdate repoRecipeStepUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/steps/{stepId}'
      .replaceAll('{stepId}', stepId);

    // ignore: prefer_final_locals
    Object? postBody = repoRecipeStepUpdate;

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

  /// Update Recipe Step
  ///
  /// Parameters:
  ///
  /// * [String] stepId (required):
  ///   Step ID
  ///
  /// * [RepoRecipeStepUpdate] repoRecipeStepUpdate (required):
  ///   Step Data
  Future<RepoRecipeStepOut?> v1RecipesStepsStepIdPut(String stepId, RepoRecipeStepUpdate repoRecipeStepUpdate,) async {
    final response = await v1RecipesStepsStepIdPutWithHttpInfo(stepId, repoRecipeStepUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeStepOut',) as RepoRecipeStepOut;
    
    }
    return null;
  }

  /// Get All Recipe Tags
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1RecipesTagsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/tags';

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

  /// Get All Recipe Tags
  Future<List<RepoRecipeTagOut>?> v1RecipesTagsGet() async {
    final response = await v1RecipesTagsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoRecipeTagOut>') as List)
        .cast<RepoRecipeTagOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Create Recipe Tag
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoRecipeTagCreate] repoRecipeTagCreate (required):
  ///   Tag Data
  Future<Response> v1RecipesTagsPostWithHttpInfo(RepoRecipeTagCreate repoRecipeTagCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/tags';

    // ignore: prefer_final_locals
    Object? postBody = repoRecipeTagCreate;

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

  /// Create Recipe Tag
  ///
  /// Parameters:
  ///
  /// * [RepoRecipeTagCreate] repoRecipeTagCreate (required):
  ///   Tag Data
  Future<RepoRecipeTagOut?> v1RecipesTagsPost(RepoRecipeTagCreate repoRecipeTagCreate,) async {
    final response = await v1RecipesTagsPostWithHttpInfo(repoRecipeTagCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeTagOut',) as RepoRecipeTagOut;
    
    }
    return null;
  }

  /// Delete Recipe Tag
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] tagId (required):
  ///   Tag ID
  Future<Response> v1RecipesTagsTagIdDeleteWithHttpInfo(String tagId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/tags/{tagId}'
      .replaceAll('{tagId}', tagId);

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

  /// Delete Recipe Tag
  ///
  /// Parameters:
  ///
  /// * [String] tagId (required):
  ///   Tag ID
  Future<void> v1RecipesTagsTagIdDelete(String tagId,) async {
    final response = await v1RecipesTagsTagIdDeleteWithHttpInfo(tagId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Recipe Tag
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] tagId (required):
  ///   Tag ID
  ///
  /// * [RepoRecipeTagUpdate] repoRecipeTagUpdate (required):
  ///   Tag Data
  Future<Response> v1RecipesTagsTagIdPutWithHttpInfo(String tagId, RepoRecipeTagUpdate repoRecipeTagUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/recipes/tags/{tagId}'
      .replaceAll('{tagId}', tagId);

    // ignore: prefer_final_locals
    Object? postBody = repoRecipeTagUpdate;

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

  /// Update Recipe Tag
  ///
  /// Parameters:
  ///
  /// * [String] tagId (required):
  ///   Tag ID
  ///
  /// * [RepoRecipeTagUpdate] repoRecipeTagUpdate (required):
  ///   Tag Data
  Future<RepoRecipeTagOut?> v1RecipesTagsTagIdPut(String tagId, RepoRecipeTagUpdate repoRecipeTagUpdate,) async {
    final response = await v1RecipesTagsTagIdPutWithHttpInfo(tagId, repoRecipeTagUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoRecipeTagOut',) as RepoRecipeTagOut;
    
    }
    return null;
  }
}
