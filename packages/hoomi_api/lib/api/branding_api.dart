//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class BrandingApi {
  BrandingApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Update Help Links
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1HelpLinksUpdateBody] v1HelpLinksUpdateBody (required):
  ///   Help Links
  Future<Response> v1BrandingHelpLinksPutWithHttpInfo(V1HelpLinksUpdateBody v1HelpLinksUpdateBody,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/branding/help-links';

    // ignore: prefer_final_locals
    Object? postBody = v1HelpLinksUpdateBody;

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

  /// Update Help Links
  ///
  /// Parameters:
  ///
  /// * [V1HelpLinksUpdateBody] v1HelpLinksUpdateBody (required):
  ///   Help Links
  Future<V1BrandingInfo?> v1BrandingHelpLinksPut(V1HelpLinksUpdateBody v1HelpLinksUpdateBody,) async {
    final response = await v1BrandingHelpLinksPutWithHttpInfo(v1HelpLinksUpdateBody,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1BrandingInfo',) as V1BrandingInfo;
    
    }
    return null;
  }

  /// Delete Branding Logo
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1BrandingLogoDeleteWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/branding/logo';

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

  /// Delete Branding Logo
  Future<V1BrandingInfo?> v1BrandingLogoDelete() async {
    final response = await v1BrandingLogoDeleteWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1BrandingInfo',) as V1BrandingInfo;
    
    }
    return null;
  }

  /// Serve Branding Logo
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1BrandingLogoGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/branding/logo';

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

  /// Serve Branding Logo
  Future<void> v1BrandingLogoGet() async {
    final response = await v1BrandingLogoGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Upload Branding Logo
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] file (required):
  ///   Logo image file
  Future<Response> v1BrandingLogoPostWithHttpInfo(MultipartFile file,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/branding/logo';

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

  /// Upload Branding Logo
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] file (required):
  ///   Logo image file
  Future<V1BrandingInfo?> v1BrandingLogoPost(MultipartFile file,) async {
    final response = await v1BrandingLogoPostWithHttpInfo(file,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1BrandingInfo',) as V1BrandingInfo;
    
    }
    return null;
  }

  /// Update Branding
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1BrandingUpdateBody] v1BrandingUpdateBody (required):
  ///   Branding Update
  Future<Response> v1BrandingPutWithHttpInfo(V1BrandingUpdateBody v1BrandingUpdateBody,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/branding';

    // ignore: prefer_final_locals
    Object? postBody = v1BrandingUpdateBody;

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

  /// Update Branding
  ///
  /// Parameters:
  ///
  /// * [V1BrandingUpdateBody] v1BrandingUpdateBody (required):
  ///   Branding Update
  Future<V1BrandingInfo?> v1BrandingPut(V1BrandingUpdateBody v1BrandingUpdateBody,) async {
    final response = await v1BrandingPutWithHttpInfo(v1BrandingUpdateBody,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1BrandingInfo',) as V1BrandingInfo;
    
    }
    return null;
  }

  /// Update Support Links
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1SupportLinksUpdateBody] v1SupportLinksUpdateBody (required):
  ///   Support Links
  Future<Response> v1BrandingSupportLinksPutWithHttpInfo(V1SupportLinksUpdateBody v1SupportLinksUpdateBody,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/branding/support-links';

    // ignore: prefer_final_locals
    Object? postBody = v1SupportLinksUpdateBody;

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

  /// Update Support Links
  ///
  /// Parameters:
  ///
  /// * [V1SupportLinksUpdateBody] v1SupportLinksUpdateBody (required):
  ///   Support Links
  Future<V1BrandingInfo?> v1BrandingSupportLinksPut(V1SupportLinksUpdateBody v1SupportLinksUpdateBody,) async {
    final response = await v1BrandingSupportLinksPutWithHttpInfo(v1SupportLinksUpdateBody,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1BrandingInfo',) as V1BrandingInfo;
    
    }
    return null;
  }
}
