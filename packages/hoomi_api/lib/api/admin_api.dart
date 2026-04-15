//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class AdminApi {
  AdminApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get All Auth Providers
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1AdminAuthProvidersGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/auth/providers';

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

  /// Get All Auth Providers
  Future<V1ResultsRepoAuthProviderOut?> v1AdminAuthProvidersGet() async {
    final response = await v1AdminAuthProvidersGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1ResultsRepoAuthProviderOut',) as V1ResultsRepoAuthProviderOut;
    
    }
    return null;
  }

  /// Create Auth Provider
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoAuthProviderCreate] repoAuthProviderCreate (required):
  ///   Auth Provider
  Future<Response> v1AdminAuthProvidersPostWithHttpInfo(RepoAuthProviderCreate repoAuthProviderCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/auth/providers';

    // ignore: prefer_final_locals
    Object? postBody = repoAuthProviderCreate;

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

  /// Create Auth Provider
  ///
  /// Parameters:
  ///
  /// * [RepoAuthProviderCreate] repoAuthProviderCreate (required):
  ///   Auth Provider
  Future<V1Wrapped?> v1AdminAuthProvidersPost(RepoAuthProviderCreate repoAuthProviderCreate,) async {
    final response = await v1AdminAuthProvidersPostWithHttpInfo(repoAuthProviderCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1Wrapped',) as V1Wrapped;
    
    }
    return null;
  }

  /// Delete Auth Provider
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider Slug
  ///
  /// * [bool] force:
  ///   Force disable instead of delete when users are linked
  Future<Response> v1AdminAuthProvidersSlugDeleteWithHttpInfo(String slug, { bool? force, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/auth/providers/{slug}'
      .replaceAll('{slug}', slug);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (force != null) {
      queryParams.addAll(_queryParams('', 'force', force));
    }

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

  /// Delete Auth Provider
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider Slug
  ///
  /// * [bool] force:
  ///   Force disable instead of delete when users are linked
  Future<void> v1AdminAuthProvidersSlugDelete(String slug, { bool? force, }) async {
    final response = await v1AdminAuthProvidersSlugDeleteWithHttpInfo(slug,  force: force, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Auth Provider
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider Slug
  ///
  /// * [RepoAuthProviderCreate] repoAuthProviderCreate (required):
  ///   Auth Provider
  Future<Response> v1AdminAuthProvidersSlugPutWithHttpInfo(String slug, RepoAuthProviderCreate repoAuthProviderCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/auth/providers/{slug}'
      .replaceAll('{slug}', slug);

    // ignore: prefer_final_locals
    Object? postBody = repoAuthProviderCreate;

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

  /// Update Auth Provider
  ///
  /// Parameters:
  ///
  /// * [String] slug (required):
  ///   Provider Slug
  ///
  /// * [RepoAuthProviderCreate] repoAuthProviderCreate (required):
  ///   Auth Provider
  Future<V1Wrapped?> v1AdminAuthProvidersSlugPut(String slug, RepoAuthProviderCreate repoAuthProviderCreate,) async {
    final response = await v1AdminAuthProvidersSlugPutWithHttpInfo(slug, repoAuthProviderCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1Wrapped',) as V1Wrapped;
    
    }
    return null;
  }

  /// Delete Collection (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  Future<Response> v1AdminCollectionsCollectionIdDeleteWithHttpInfo(String collectionId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/collections/{collection_id}'
      .replaceAll('{collection_id}', collectionId);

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

  /// Delete Collection (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  Future<void> v1AdminCollectionsCollectionIdDelete(String collectionId,) async {
    final response = await v1AdminCollectionsCollectionIdDeleteWithHttpInfo(collectionId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Collection Members (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  Future<Response> v1AdminCollectionsCollectionIdMembersGetWithHttpInfo(String collectionId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/collections/{collection_id}/members'
      .replaceAll('{collection_id}', collectionId);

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

  /// Get Collection Members (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  Future<List<RepoMemberDetail>?> v1AdminCollectionsCollectionIdMembersGet(String collectionId,) async {
    final response = await v1AdminCollectionsCollectionIdMembersGetWithHttpInfo(collectionId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoMemberDetail>') as List)
        .cast<RepoMemberDetail>()
        .toList(growable: false);

    }
    return null;
  }

  /// Remove Collection Member (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  ///
  /// * [String] userId (required):
  ///   User ID
  Future<Response> v1AdminCollectionsCollectionIdMembersUserIdDeleteWithHttpInfo(String collectionId, String userId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/collections/{collection_id}/members/{user_id}'
      .replaceAll('{collection_id}', collectionId)
      .replaceAll('{user_id}', userId);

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

  /// Remove Collection Member (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  ///
  /// * [String] userId (required):
  ///   User ID
  Future<void> v1AdminCollectionsCollectionIdMembersUserIdDelete(String collectionId, String userId,) async {
    final response = await v1AdminCollectionsCollectionIdMembersUserIdDeleteWithHttpInfo(collectionId, userId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Collection Member Role (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  ///
  /// * [String] userId (required):
  ///   User ID
  ///
  /// * [V1AssignRoleBody] v1AssignRoleBody (required):
  ///   Role assignment
  Future<Response> v1AdminCollectionsCollectionIdMembersUserIdRolePutWithHttpInfo(String collectionId, String userId, V1AssignRoleBody v1AssignRoleBody,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/collections/{collection_id}/members/{user_id}/role'
      .replaceAll('{collection_id}', collectionId)
      .replaceAll('{user_id}', userId);

    // ignore: prefer_final_locals
    Object? postBody = v1AssignRoleBody;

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

  /// Update Collection Member Role (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  ///
  /// * [String] userId (required):
  ///   User ID
  ///
  /// * [V1AssignRoleBody] v1AssignRoleBody (required):
  ///   Role assignment
  Future<RepoGroupMemberOut?> v1AdminCollectionsCollectionIdMembersUserIdRolePut(String collectionId, String userId, V1AssignRoleBody v1AssignRoleBody,) async {
    final response = await v1AdminCollectionsCollectionIdMembersUserIdRolePutWithHttpInfo(collectionId, userId, v1AssignRoleBody,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoGroupMemberOut',) as RepoGroupMemberOut;
    
    }
    return null;
  }

  /// Get Collection Roles (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  Future<Response> v1AdminCollectionsCollectionIdRolesGetWithHttpInfo(String collectionId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/collections/{collection_id}/roles'
      .replaceAll('{collection_id}', collectionId);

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

  /// Get Collection Roles (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] collectionId (required):
  ///   Collection ID
  Future<List<RepoRoleOut>?> v1AdminCollectionsCollectionIdRolesGet(String collectionId,) async {
    final response = await v1AdminCollectionsCollectionIdRolesGetWithHttpInfo(collectionId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoRoleOut>') as List)
        .cast<RepoRoleOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get All Collections (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1AdminCollectionsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/collections';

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

  /// Get All Collections (Admin)
  Future<List<V1AdminCollectionSummary>?> v1AdminCollectionsGet() async {
    final response = await v1AdminCollectionsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<V1AdminCollectionSummary>') as List)
        .cast<V1AdminCollectionSummary>()
        .toList(growable: false);

    }
    return null;
  }

  /// Update Landing Page Content
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1LandingPageContent] v1LandingPageContent (required):
  ///   Landing Page Content
  Future<Response> v1AdminLandingPagePutWithHttpInfo(V1LandingPageContent v1LandingPageContent,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/landing-page';

    // ignore: prefer_final_locals
    Object? postBody = v1LandingPageContent;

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

  /// Update Landing Page Content
  ///
  /// Parameters:
  ///
  /// * [V1LandingPageContent] v1LandingPageContent (required):
  ///   Landing Page Content
  Future<V1LandingPageContent?> v1AdminLandingPagePut(V1LandingPageContent v1LandingPageContent,) async {
    final response = await v1AdminLandingPagePutWithHttpInfo(v1LandingPageContent,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1LandingPageContent',) as V1LandingPageContent;
    
    }
    return null;
  }

  /// Get Instance Settings
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1AdminSettingsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/settings';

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

  /// Get Instance Settings
  Future<RepoInstanceSettings?> v1AdminSettingsGet() async {
    final response = await v1AdminSettingsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoInstanceSettings',) as RepoInstanceSettings;
    
    }
    return null;
  }

  /// Update Instance Settings
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoInstanceSettings] repoInstanceSettings (required):
  ///   Instance Settings
  Future<Response> v1AdminSettingsPutWithHttpInfo(RepoInstanceSettings repoInstanceSettings,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/settings';

    // ignore: prefer_final_locals
    Object? postBody = repoInstanceSettings;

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

  /// Update Instance Settings
  ///
  /// Parameters:
  ///
  /// * [RepoInstanceSettings] repoInstanceSettings (required):
  ///   Instance Settings
  Future<RepoInstanceSettings?> v1AdminSettingsPut(RepoInstanceSettings repoInstanceSettings,) async {
    final response = await v1AdminSettingsPutWithHttpInfo(repoInstanceSettings,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoInstanceSettings',) as RepoInstanceSettings;
    
    }
    return null;
  }

  /// Bulk Assign Default Subscription Tier (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1AdminSubscriptionBulkAssignPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/bulk-assign';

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

  /// Bulk Assign Default Subscription Tier (Admin)
  Future<V1BulkAssignResponse?> v1AdminSubscriptionBulkAssignPost() async {
    final response = await v1AdminSubscriptionBulkAssignPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1BulkAssignResponse',) as V1BulkAssignResponse;
    
    }
    return null;
  }

  /// Get User Payment History (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] userId (required):
  ///   User ID
  Future<Response> v1AdminSubscriptionPaymentsUserIdGetWithHttpInfo(String userId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/payments/{user_id}'
      .replaceAll('{user_id}', userId);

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

  /// Get User Payment History (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] userId (required):
  ///   User ID
  Future<List<RepoPaymentEventOut>?> v1AdminSubscriptionPaymentsUserIdGet(String userId,) async {
    final response = await v1AdminSubscriptionPaymentsUserIdGetWithHttpInfo(userId,);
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

  /// Get All Subscription Tiers (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1AdminSubscriptionTiersGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/tiers';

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

  /// Get All Subscription Tiers (Admin)
  Future<List<RepoSubscriptionTierOut>?> v1AdminSubscriptionTiersGet() async {
    final response = await v1AdminSubscriptionTiersGetWithHttpInfo();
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

  /// Delete Subscription Tier (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Tier ID
  Future<Response> v1AdminSubscriptionTiersIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/tiers/{id}'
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

  /// Delete Subscription Tier (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Tier ID
  Future<void> v1AdminSubscriptionTiersIdDelete(String id,) async {
    final response = await v1AdminSubscriptionTiersIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update Subscription Tier (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Tier ID
  ///
  /// * [RepoSubscriptionTierUpdate] repoSubscriptionTierUpdate (required):
  ///   Subscription Tier Update
  Future<Response> v1AdminSubscriptionTiersIdPutWithHttpInfo(String id, RepoSubscriptionTierUpdate repoSubscriptionTierUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/tiers/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = repoSubscriptionTierUpdate;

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

  /// Update Subscription Tier (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Tier ID
  ///
  /// * [RepoSubscriptionTierUpdate] repoSubscriptionTierUpdate (required):
  ///   Subscription Tier Update
  Future<RepoSubscriptionTierOut?> v1AdminSubscriptionTiersIdPut(String id, RepoSubscriptionTierUpdate repoSubscriptionTierUpdate,) async {
    final response = await v1AdminSubscriptionTiersIdPutWithHttpInfo(id, repoSubscriptionTierUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSubscriptionTierOut',) as RepoSubscriptionTierOut;
    
    }
    return null;
  }

  /// Create Subscription Tier (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoSubscriptionTierCreate] repoSubscriptionTierCreate (required):
  ///   Subscription Tier
  Future<Response> v1AdminSubscriptionTiersPostWithHttpInfo(RepoSubscriptionTierCreate repoSubscriptionTierCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/tiers';

    // ignore: prefer_final_locals
    Object? postBody = repoSubscriptionTierCreate;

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

  /// Create Subscription Tier (Admin)
  ///
  /// Parameters:
  ///
  /// * [RepoSubscriptionTierCreate] repoSubscriptionTierCreate (required):
  ///   Subscription Tier
  Future<RepoSubscriptionTierOut?> v1AdminSubscriptionTiersPost(RepoSubscriptionTierCreate repoSubscriptionTierCreate,) async {
    final response = await v1AdminSubscriptionTiersPostWithHttpInfo(repoSubscriptionTierCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoSubscriptionTierOut',) as RepoSubscriptionTierOut;
    
    }
    return null;
  }

  /// Get User Usage Summary (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] userId (required):
  ///   User ID
  Future<Response> v1AdminSubscriptionUsageUserIdGetWithHttpInfo(String userId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/usage/{user_id}'
      .replaceAll('{user_id}', userId);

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

  /// Get User Usage Summary (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] userId (required):
  ///   User ID
  Future<ServicesUserUsageSummary?> v1AdminSubscriptionUsageUserIdGet(String userId,) async {
    final response = await v1AdminSubscriptionUsageUserIdGetWithHttpInfo(userId,);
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

  /// Get All User Subscriptions (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1AdminSubscriptionUsersGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/users';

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

  /// Get All User Subscriptions (Admin)
  Future<List<V1AdminUserSubscriptionResponse>?> v1AdminSubscriptionUsersGet() async {
    final response = await v1AdminSubscriptionUsersGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<V1AdminUserSubscriptionResponse>') as List)
        .cast<V1AdminUserSubscriptionResponse>()
        .toList(growable: false);

    }
    return null;
  }

  /// Assign Subscription Tier to User (Admin)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] userId (required):
  ///   User ID
  ///
  /// * [V1AdminAssignTierRequest] v1AdminAssignTierRequest (required):
  ///   Tier assignment
  Future<Response> v1AdminSubscriptionUsersUserIdPutWithHttpInfo(String userId, V1AdminAssignTierRequest v1AdminAssignTierRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/admin/subscription/users/{user_id}'
      .replaceAll('{user_id}', userId);

    // ignore: prefer_final_locals
    Object? postBody = v1AdminAssignTierRequest;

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

  /// Assign Subscription Tier to User (Admin)
  ///
  /// Parameters:
  ///
  /// * [String] userId (required):
  ///   User ID
  ///
  /// * [V1AdminAssignTierRequest] v1AdminAssignTierRequest (required):
  ///   Tier assignment
  Future<RepoUserSubscriptionOut?> v1AdminSubscriptionUsersUserIdPut(String userId, V1AdminAssignTierRequest v1AdminAssignTierRequest,) async {
    final response = await v1AdminSubscriptionUsersUserIdPutWithHttpInfo(userId, v1AdminAssignTierRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoUserSubscriptionOut',) as RepoUserSubscriptionOut;
    
    }
    return null;
  }
}
