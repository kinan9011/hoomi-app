//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class UserApi {
  UserApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Change Password
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1ChangePassword] v1ChangePassword (required):
  ///   Password Payload
  Future<Response> v1UsersChangePasswordPutWithHttpInfo(V1ChangePassword v1ChangePassword,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/change-password';

    // ignore: prefer_final_locals
    Object? postBody = v1ChangePassword;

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

  /// Change Password
  ///
  /// Parameters:
  ///
  /// * [V1ChangePassword] v1ChangePassword (required):
  ///   Password Payload
  Future<void> v1UsersChangePasswordPut(V1ChangePassword v1ChangePassword,) async {
    final response = await v1UsersChangePasswordPutWithHttpInfo(v1ChangePassword,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Register New User
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [ServicesUserRegistration] servicesUserRegistration (required):
  ///   User Data
  Future<Response> v1UsersRegisterPostWithHttpInfo(ServicesUserRegistration servicesUserRegistration,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/register';

    // ignore: prefer_final_locals
    Object? postBody = servicesUserRegistration;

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

  /// Register New User
  ///
  /// Parameters:
  ///
  /// * [ServicesUserRegistration] servicesUserRegistration (required):
  ///   User Data
  Future<void> v1UsersRegisterPost(ServicesUserRegistration servicesUserRegistration,) async {
    final response = await v1UsersRegisterPostWithHttpInfo(servicesUserRegistration,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Linked Auth Accounts
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfAuthLinksGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/auth-links';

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

  /// Get Linked Auth Accounts
  Future<V1ResultsRepoAuthLinkOut?> v1UsersSelfAuthLinksGet() async {
    final response = await v1UsersSelfAuthLinksGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ResultsRepoAuthLinkOut',) as V1ResultsRepoAuthLinkOut;
    
    }
    return null;
  }

  /// Unlink Auth Account
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Auth Link ID
  Future<Response> v1UsersSelfAuthLinksIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/auth-links/{id}'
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

  /// Unlink Auth Account
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Auth Link ID
  Future<void> v1UsersSelfAuthLinksIdDelete(String id,) async {
    final response = await v1UsersSelfAuthLinksIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Initiate OAuth Account Linking
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider Slug
  Future<Response> v1UsersSelfAuthLinksSlugPostWithHttpInfo(String slug,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/auth-links/{slug}'
      .replaceAll('{slug}', slug);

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

  /// Initiate OAuth Account Linking
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider Slug
  Future<void> v1UsersSelfAuthLinksSlugPost(String slug,) async {
    final response = await v1UsersSelfAuthLinksSlugPostWithHttpInfo(slug,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Delete Account
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfDeleteWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self';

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

  /// Delete Account
  Future<void> v1UsersSelfDelete() async {
    final response = await v1UsersSelfDeleteWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get User Self
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self';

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

  /// Get User Self
  Future<V1UsersSelfGet200Response?> v1UsersSelfGet() async {
    final response = await v1UsersSelfGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1UsersSelfGet200Response',) as V1UsersSelfGet200Response;
    
    }
    return null;
  }

  /// Update Account
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoUserUpdate] repoUserUpdate (required):
  ///   User Data
  Future<Response> v1UsersSelfPutWithHttpInfo(RepoUserUpdate repoUserUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self';

    // ignore: prefer_final_locals
    Object? postBody = repoUserUpdate;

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

  /// Update Account
  ///
  /// Parameters:
  ///
  /// * [RepoUserUpdate] repoUserUpdate (required):
  ///   User Data
  Future<V1UsersSelfPut200Response?> v1UsersSelfPut(RepoUserUpdate repoUserUpdate,) async {
    final response = await v1UsersSelfPutWithHttpInfo(repoUserUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1UsersSelfPut200Response',) as V1UsersSelfPut200Response;
    
    }
    return null;
  }
}
