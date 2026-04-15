//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class Class2FAApi {
  Class2FAApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Regenerate Recovery Codes
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelf2faRecoveryCodesRegeneratePostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/2fa/recovery-codes/regenerate';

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

  /// Regenerate Recovery Codes
  Future<Map<String, Object>?> v1UsersSelf2faRecoveryCodesRegeneratePost() async {
    final response = await v1UsersSelf2faRecoveryCodesRegeneratePostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return Map<String, Object>.from(await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Map<String, Object>'),);

    }
    return null;
  }

  /// Get 2FA Status
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelf2faStatusGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/2fa/status';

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

  /// Get 2FA Status
  Future<ServicesTwoFactorStatus?> v1UsersSelf2faStatusGet() async {
    final response = await v1UsersSelf2faStatusGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ServicesTwoFactorStatus',) as ServicesTwoFactorStatus;
    
    }
    return null;
  }

  /// Verify 2FA during login
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Object] body (required):
  ///   2FA verification
  Future<Response> v1UsersSelf2faVerifyPostWithHttpInfo(Object body,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/2fa/verify';

    // ignore: prefer_final_locals
    Object? postBody = body;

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

  /// Verify 2FA during login
  ///
  /// Parameters:
  ///
  /// * [Object] body (required):
  ///   2FA verification
  Future<V1TokenResponse?> v1UsersSelf2faVerifyPost(Object body,) async {
    final response = await v1UsersSelf2faVerifyPostWithHttpInfo(body,);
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

  /// Disable TOTP
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfTotpDeleteWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/totp';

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

  /// Disable TOTP
  Future<void> v1UsersSelfTotpDelete() async {
    final response = await v1UsersSelfTotpDeleteWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Setup TOTP
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfTotpSetupPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/totp/setup';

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

  /// Setup TOTP
  Future<ServicesTOTPSetupResult?> v1UsersSelfTotpSetupPost() async {
    final response = await v1UsersSelfTotpSetupPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ServicesTOTPSetupResult',) as ServicesTOTPSetupResult;
    
    }
    return null;
  }

  /// Verify TOTP Setup
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Object] body (required):
  ///   TOTP code
  Future<Response> v1UsersSelfTotpVerifyPostWithHttpInfo(Object body,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/totp/verify';

    // ignore: prefer_final_locals
    Object? postBody = body;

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

  /// Verify TOTP Setup
  ///
  /// Parameters:
  ///
  /// * [Object] body (required):
  ///   TOTP code
  Future<Map<String, Object>?> v1UsersSelfTotpVerifyPost(Object body,) async {
    final response = await v1UsersSelfTotpVerifyPostWithHttpInfo(body,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return Map<String, Object>.from(await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Map<String, Object>'),);

    }
    return null;
  }

  /// Delete WebAuthn Credential
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Credential ID
  Future<Response> v1UsersSelfWebauthnIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/webauthn/{id}'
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

  /// Delete WebAuthn Credential
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Credential ID
  Future<void> v1UsersSelfWebauthnIdDelete(String id,) async {
    final response = await v1UsersSelfWebauthnIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Begin WebAuthn Registration
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfWebauthnRegisterBeginPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/webauthn/register/begin';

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

  /// Begin WebAuthn Registration
  Future<void> v1UsersSelfWebauthnRegisterBeginPost() async {
    final response = await v1UsersSelfWebauthnRegisterBeginPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Finish WebAuthn Registration
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfWebauthnRegisterFinishPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/webauthn/register/finish';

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

  /// Finish WebAuthn Registration
  Future<void> v1UsersSelfWebauthnRegisterFinishPost() async {
    final response = await v1UsersSelfWebauthnRegisterFinishPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }
}
