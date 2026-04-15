//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class SubscriptionApi {
  SubscriptionApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Cancel Subscription
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1SubscriptionCancelPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/subscription/cancel';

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

  /// Cancel Subscription
  Future<void> v1SubscriptionCancelPost() async {
    final response = await v1SubscriptionCancelPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Create Subscription Checkout Session
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1SubscriptionCheckoutPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/subscription/checkout';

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

  /// Create Subscription Checkout Session
  Future<void> v1SubscriptionCheckoutPost() async {
    final response = await v1SubscriptionCheckoutPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Create Subscription Portal Session
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1SubscriptionPortalPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/subscription/portal';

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

  /// Create Subscription Portal Session
  Future<void> v1SubscriptionPortalPost() async {
    final response = await v1SubscriptionPortalPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Self-Assign Free Tier
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1SubscriptionSelfAssignPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/subscription/self-assign';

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

  /// Self-Assign Free Tier
  Future<void> v1SubscriptionSelfAssignPost() async {
    final response = await v1SubscriptionSelfAssignPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Available Subscription Tiers
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1SubscriptionTiersGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/subscription/tiers';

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

  /// Get Available Subscription Tiers
  Future<List<RepoSubscriptionTierOut>?> v1SubscriptionTiersGet() async {
    final response = await v1SubscriptionTiersGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoSubscriptionTierOut>') as List)
        .cast<RepoSubscriptionTierOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get User Payment History
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfPaymentsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/payments';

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

  /// Get User Payment History
  Future<List<RepoPaymentEventOut>?> v1UsersSelfPaymentsGet() async {
    final response = await v1UsersSelfPaymentsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoPaymentEventOut>') as List)
        .cast<RepoPaymentEventOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get User Subscription
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfSubscriptionGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/subscription';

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

  /// Get User Subscription
  Future<ServicesSubscriptionContext?> v1UsersSelfSubscriptionGet() async {
    final response = await v1UsersSelfSubscriptionGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ServicesSubscriptionContext',) as ServicesSubscriptionContext;
    
    }
    return null;
  }

  /// Get User Usage Summary
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1UsersSelfUsageGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/users/self/usage';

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

  /// Get User Usage Summary
  Future<ServicesUserUsageSummary?> v1UsersSelfUsageGet() async {
    final response = await v1UsersSelfUsageGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ServicesUserUsageSummary',) as ServicesUserUsageSummary;
    
    }
    return null;
  }
}
