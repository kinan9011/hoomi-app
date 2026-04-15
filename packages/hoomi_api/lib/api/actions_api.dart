//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ActionsApi {
  ActionsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Create Missing Thumbnails
  ///
  /// Creates thumbnails for items that are missing them
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ActionsCreateMissingThumbnailsPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/actions/create-missing-thumbnails';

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

  /// Create Missing Thumbnails
  ///
  /// Creates thumbnails for items that are missing them
  Future<V1ActionAmountResult?> v1ActionsCreateMissingThumbnailsPost() async {
    final response = await v1ActionsCreateMissingThumbnailsPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ActionAmountResult',) as V1ActionAmountResult;
    
    }
    return null;
  }

  /// Ensure Asset IDs
  ///
  /// Ensures all items in the database have an asset ID
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ActionsEnsureAssetIdsPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/actions/ensure-asset-ids';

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

  /// Ensure Asset IDs
  ///
  /// Ensures all items in the database have an asset ID
  Future<V1ActionAmountResult?> v1ActionsEnsureAssetIdsPost() async {
    final response = await v1ActionsEnsureAssetIdsPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ActionAmountResult',) as V1ActionAmountResult;
    
    }
    return null;
  }

  /// Ensures Import Refs
  ///
  /// Ensures all items in the database have an import ref
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ActionsEnsureImportRefsPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/actions/ensure-import-refs';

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

  /// Ensures Import Refs
  ///
  /// Ensures all items in the database have an import ref
  Future<V1ActionAmountResult?> v1ActionsEnsureImportRefsPost() async {
    final response = await v1ActionsEnsureImportRefsPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ActionAmountResult',) as V1ActionAmountResult;
    
    }
    return null;
  }

  /// Set Primary Photos
  ///
  /// Sets the first photo of each item as the primary photo
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ActionsSetPrimaryPhotosPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/actions/set-primary-photos';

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

  /// Set Primary Photos
  ///
  /// Sets the first photo of each item as the primary photo
  Future<V1ActionAmountResult?> v1ActionsSetPrimaryPhotosPost() async {
    final response = await v1ActionsSetPrimaryPhotosPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ActionAmountResult',) as V1ActionAmountResult;
    
    }
    return null;
  }

  /// Wipe Inventory
  ///
  /// Deletes all items in the inventory
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1WipeInventoryOptions] v1WipeInventoryOptions:
  ///   Wipe options
  Future<Response> v1ActionsWipeInventoryPostWithHttpInfo({ V1WipeInventoryOptions? v1WipeInventoryOptions, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/actions/wipe-inventory';

    // ignore: prefer_final_locals
    Object? postBody = v1WipeInventoryOptions;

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

  /// Wipe Inventory
  ///
  /// Deletes all items in the inventory
  ///
  /// Parameters:
  ///
  /// * [V1WipeInventoryOptions] v1WipeInventoryOptions:
  ///   Wipe options
  Future<V1ActionAmountResult?> v1ActionsWipeInventoryPost({ V1WipeInventoryOptions? v1WipeInventoryOptions, }) async {
    final response = await v1ActionsWipeInventoryPostWithHttpInfo( v1WipeInventoryOptions: v1WipeInventoryOptions, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ActionAmountResult',) as V1ActionAmountResult;
    
    }
    return null;
  }

  /// Zero Out Time Fields
  ///
  /// Resets all item date fields to the beginning of the day
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ActionsZeroItemTimeFieldsPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/actions/zero-item-time-fields';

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

  /// Zero Out Time Fields
  ///
  /// Resets all item date fields to the beginning of the day
  Future<V1ActionAmountResult?> v1ActionsZeroItemTimeFieldsPost() async {
    final response = await v1ActionsZeroItemTimeFieldsPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ActionAmountResult',) as V1ActionAmountResult;
    
    }
    return null;
  }
}
