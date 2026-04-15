//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ItemsAttachmentsApi {
  ItemsAttachmentsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Delete Item Attachment
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] attachmentId (required):
  ///   Attachment ID
  Future<Response> v1ItemsIdAttachmentsAttachmentIdDeleteWithHttpInfo(String id, String attachmentId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/attachments/{attachment_id}'
      .replaceAll('{id}', id)
      .replaceAll('{attachment_id}', attachmentId);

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

  /// Delete Item Attachment
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] attachmentId (required):
  ///   Attachment ID
  Future<void> v1ItemsIdAttachmentsAttachmentIdDelete(String id, String attachmentId,) async {
    final response = await v1ItemsIdAttachmentsAttachmentIdDeleteWithHttpInfo(id, attachmentId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Item Attachment
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] attachmentId (required):
  ///   Attachment ID
  Future<Response> v1ItemsIdAttachmentsAttachmentIdGetWithHttpInfo(String id, String attachmentId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/attachments/{attachment_id}'
      .replaceAll('{id}', id)
      .replaceAll('{attachment_id}', attachmentId);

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

  /// Get Item Attachment
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] attachmentId (required):
  ///   Attachment ID
  Future<V1ItemAttachmentToken?> v1ItemsIdAttachmentsAttachmentIdGet(String id, String attachmentId,) async {
    final response = await v1ItemsIdAttachmentsAttachmentIdGetWithHttpInfo(id, attachmentId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ItemAttachmentToken',) as V1ItemAttachmentToken;
    
    }
    return null;
  }

  /// Update Item Attachment
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] attachmentId (required):
  ///   Attachment ID
  ///
  /// * [RepoItemAttachmentUpdate] repoItemAttachmentUpdate (required):
  ///   Attachment Update
  Future<Response> v1ItemsIdAttachmentsAttachmentIdPutWithHttpInfo(String id, String attachmentId, RepoItemAttachmentUpdate repoItemAttachmentUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/attachments/{attachment_id}'
      .replaceAll('{id}', id)
      .replaceAll('{attachment_id}', attachmentId);

    // ignore: prefer_final_locals
    Object? postBody = repoItemAttachmentUpdate;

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

  /// Update Item Attachment
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [String] attachmentId (required):
  ///   Attachment ID
  ///
  /// * [RepoItemAttachmentUpdate] repoItemAttachmentUpdate (required):
  ///   Attachment Update
  Future<RepoItemOut?> v1ItemsIdAttachmentsAttachmentIdPut(String id, String attachmentId, RepoItemAttachmentUpdate repoItemAttachmentUpdate,) async {
    final response = await v1ItemsIdAttachmentsAttachmentIdPutWithHttpInfo(id, attachmentId, repoItemAttachmentUpdate,);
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

  /// Create Item Attachment
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [MultipartFile] file (required):
  ///   File attachment
  ///
  /// * [String] name (required):
  ///   name of the file including extension
  ///
  /// * [String] type:
  ///   Type of file
  ///
  /// * [bool] primary:
  ///   Is this the primary attachment
  Future<Response> v1ItemsIdAttachmentsPostWithHttpInfo(String id, MultipartFile file, String name, { String? type, bool? primary, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/items/{id}/attachments'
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
    if (type != null) {
      hasFields = true;
      mp.fields[r'type'] = parameterToString(type);
    }
    if (primary != null) {
      hasFields = true;
      mp.fields[r'primary'] = parameterToString(primary);
    }
    if (name != null) {
      hasFields = true;
      mp.fields[r'name'] = parameterToString(name);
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

  /// Create Item Attachment
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Item ID
  ///
  /// * [MultipartFile] file (required):
  ///   File attachment
  ///
  /// * [String] name (required):
  ///   name of the file including extension
  ///
  /// * [String] type:
  ///   Type of file
  ///
  /// * [bool] primary:
  ///   Is this the primary attachment
  Future<RepoItemOut?> v1ItemsIdAttachmentsPost(String id, MultipartFile file, String name, { String? type, bool? primary, }) async {
    final response = await v1ItemsIdAttachmentsPostWithHttpInfo(id, file, name,  type: type, primary: primary, );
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
}
