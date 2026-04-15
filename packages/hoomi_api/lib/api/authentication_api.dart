//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class AuthenticationApi {
  AuthenticationApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// OIDC Callback Handler
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] code (required):
  ///   Authorization code
  ///
  /// * [String] state (required):
  ///   State parameter
  Future<Response> v1UsersLoginOidcCallbackGetWithHttpInfo(String code, String state,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/login/oidc/callback';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'code', code));
      queryParams.addAll(_queryParams('', 'state', state));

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

  /// OIDC Callback Handler
  ///
  /// Parameters:
  ///
  /// * [String] code (required):
  ///   Authorization code
  ///
  /// * [String] state (required):
  ///   State parameter
  Future<void> v1UsersLoginOidcCallbackGet(String code, String state,) async {
    final response = await v1UsersLoginOidcCallbackGetWithHttpInfo(code, state,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// OIDC Login Initiation
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersLoginOidcGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/login/oidc';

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

  /// OIDC Login Initiation
  Future<void> v1UsersLoginOidcGet() async {
    final response = await v1UsersLoginOidcGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// User Login
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] provider:
  ///   auth provider
  ///
  /// * [String] password:
  ///
  /// * [bool] stayLoggedIn:
  ///
  /// * [String] username:
  Future<Response> v1UsersLoginPostWithHttpInfo({ String? provider, String? password, bool? stayLoggedIn, String? username, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/login';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (provider != null) {
      queryParams.addAll(_queryParams('', 'provider', provider));
    }

    const contentTypes = <String>['application/x-www-form-urlencoded', 'application/json'];

    if (password != null) {
      formParams[r'password'] = parameterToString(password);
    }
    if (stayLoggedIn != null) {
      formParams[r'stayLoggedIn'] = parameterToString(stayLoggedIn);
    }
    if (username != null) {
      formParams[r'username'] = parameterToString(username);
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

  /// User Login
  ///
  /// Parameters:
  ///
  /// * [String] provider:
  ///   auth provider
  ///
  /// * [String] password:
  ///
  /// * [bool] stayLoggedIn:
  ///
  /// * [String] username:
  Future<V1TokenResponse?> v1UsersLoginPost({ String? provider, String? password, bool? stayLoggedIn, String? username, }) async {
    final response = await v1UsersLoginPostWithHttpInfo( provider: provider, password: password, stayLoggedIn: stayLoggedIn, username: username, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1TokenResponse',) as V1TokenResponse;
    
    }
    return null;
  }

  /// Dynamic Provider Callback Handler
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider slug
  ///
  /// * [String] code (required):
  ///   Authorization code
  ///
  /// * [String] state (required):
  ///   State parameter
  Future<Response> v1UsersLoginSlugCallbackGetWithHttpInfo(String slug, String code, String state,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/login/{slug}/callback'
      .replaceAll('{slug}', slug);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'code', code));
      queryParams.addAll(_queryParams('', 'state', state));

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

  /// Dynamic Provider Callback Handler
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider slug
  ///
  /// * [String] code (required):
  ///   Authorization code
  ///
  /// * [String] state (required):
  ///   State parameter
  Future<void> v1UsersLoginSlugCallbackGet(String slug, String code, String state,) async {
    final response = await v1UsersLoginSlugCallbackGetWithHttpInfo(slug, code, state,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Dynamic Provider Login Initiation
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider slug
  Future<Response> v1UsersLoginSlugGetWithHttpInfo(String slug,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/login/{slug}'
      .replaceAll('{slug}', slug);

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

  /// Dynamic Provider Login Initiation
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider slug
  Future<void> v1UsersLoginSlugGet(String slug,) async {
    final response = await v1UsersLoginSlugGetWithHttpInfo(slug,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// User Logout
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersLogoutPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/logout';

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

  /// User Logout
  Future<void> v1UsersLogoutPost() async {
    final response = await v1UsersLogoutPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// User Token Refresh
  ///
  /// handleAuthRefresh returns a handler that will issue a new token from an existing token. This does not validate that the user still exists within the database.
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersRefreshGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/refresh';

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

  /// User Token Refresh
  ///
  /// handleAuthRefresh returns a handler that will issue a new token from an existing token. This does not validate that the user still exists within the database.
  Future<void> v1UsersRefreshGet() async {
    final response = await v1UsersRefreshGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }
}
