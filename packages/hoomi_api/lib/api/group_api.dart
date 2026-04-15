//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class GroupApi {
  GroupApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get All Groups
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsAllGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/all';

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

  /// Get All Groups
  Future<List<RepoGroup>?> v1GroupsAllGet() async {
    final response = await v1GroupsAllGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoGroup>') as List)
        .cast<RepoGroup>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete Group
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsDeleteWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups';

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

  /// Delete Group
  Future<void> v1GroupsDelete() async {
    final response = await v1GroupsDeleteWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Group
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups';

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

  /// Get Group
  Future<RepoGroup?> v1GroupsGet() async {
    final response = await v1GroupsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoGroup',) as RepoGroup;
    
    }
    return null;
  }

  /// Get All Group Invitations
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsInvitationsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/invitations';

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

  /// Get All Group Invitations
  Future<List<RepoGroupInvitation>?> v1GroupsInvitationsGet() async {
    final response = await v1GroupsInvitationsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoGroupInvitation>') as List)
        .cast<RepoGroupInvitation>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete Group Invitation
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Invitation ID
  Future<Response> v1GroupsInvitationsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/invitations/{id}'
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

  /// Delete Group Invitation
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Invitation ID
  Future<void> v1GroupsInvitationsIdDelete(String id,) async {
    final response = await v1GroupsInvitationsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Accept Group Invitation
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Invitation Token
  Future<Response> v1GroupsInvitationsIdPostWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/invitations/{id}'
      .replaceAll('{id}', id);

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

  /// Accept Group Invitation
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Invitation Token
  Future<V1GroupAcceptInvitationResponse?> v1GroupsInvitationsIdPost(String id,) async {
    final response = await v1GroupsInvitationsIdPostWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1GroupAcceptInvitationResponse',) as V1GroupAcceptInvitationResponse;
    
    }
    return null;
  }

  /// Create Group Invitation
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1GroupInvitationCreate] v1GroupInvitationCreate (required):
  ///   User Data
  Future<Response> v1GroupsInvitationsPostWithHttpInfo(V1GroupInvitationCreate v1GroupInvitationCreate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/invitations';

    // ignore: prefer_final_locals
    Object? postBody = v1GroupInvitationCreate;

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

  /// Create Group Invitation
  ///
  /// Parameters:
  ///
  /// * [V1GroupInvitationCreate] v1GroupInvitationCreate (required):
  ///   User Data
  Future<V1GroupInvitation?> v1GroupsInvitationsPost(V1GroupInvitationCreate v1GroupInvitationCreate,) async {
    final response = await v1GroupsInvitationsPostWithHttpInfo(v1GroupInvitationCreate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1GroupInvitation',) as V1GroupInvitation;
    
    }
    return null;
  }

  /// Get All Group Members
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsMembersGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/members';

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

  /// Get All Group Members
  Future<List<RepoUserSummary>?> v1GroupsMembersGet() async {
    final response = await v1GroupsMembersGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoUserSummary>') as List)
        .cast<RepoUserSummary>()
        .toList(growable: false);

    }
    return null;
  }

  /// Add User to Group
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1GroupMemberAdd] v1GroupMemberAdd (required):
  ///   User ID
  Future<Response> v1GroupsMembersPostWithHttpInfo(V1GroupMemberAdd v1GroupMemberAdd,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/members';

    // ignore: prefer_final_locals
    Object? postBody = v1GroupMemberAdd;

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

  /// Add User to Group
  ///
  /// Parameters:
  ///
  /// * [V1GroupMemberAdd] v1GroupMemberAdd (required):
  ///   User ID
  Future<void> v1GroupsMembersPost(V1GroupMemberAdd v1GroupMemberAdd,) async {
    final response = await v1GroupsMembersPostWithHttpInfo(v1GroupMemberAdd,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Remove User from Group
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] userId (required):
  ///   User ID
  Future<Response> v1GroupsMembersUserIdDeleteWithHttpInfo(String userId,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/members/{user_id}'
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

  /// Remove User from Group
  ///
  /// Parameters:
  ///
  /// * [String] userId (required):
  ///   User ID
  Future<void> v1GroupsMembersUserIdDelete(String userId,) async {
    final response = await v1GroupsMembersUserIdDeleteWithHttpInfo(userId,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Create Group
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1CreateRequest] v1CreateRequest (required):
  ///   Create group request
  Future<Response> v1GroupsPostWithHttpInfo(V1CreateRequest v1CreateRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups';

    // ignore: prefer_final_locals
    Object? postBody = v1CreateRequest;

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

  /// Create Group
  ///
  /// Parameters:
  ///
  /// * [V1CreateRequest] v1CreateRequest (required):
  ///   Create group request
  Future<RepoGroup?> v1GroupsPost(V1CreateRequest v1CreateRequest,) async {
    final response = await v1GroupsPostWithHttpInfo(v1CreateRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoGroup',) as RepoGroup;
    
    }
    return null;
  }

  /// Update Group
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoGroupUpdate] repoGroupUpdate (required):
  ///   User Data
  Future<Response> v1GroupsPutWithHttpInfo(RepoGroupUpdate repoGroupUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups';

    // ignore: prefer_final_locals
    Object? postBody = repoGroupUpdate;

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

  /// Update Group
  ///
  /// Parameters:
  ///
  /// * [RepoGroupUpdate] repoGroupUpdate (required):
  ///   User Data
  Future<RepoGroup?> v1GroupsPut(RepoGroupUpdate repoGroupUpdate,) async {
    final response = await v1GroupsPutWithHttpInfo(repoGroupUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoGroup',) as RepoGroup;
    
    }
    return null;
  }

  /// Update Group 2FA Requirement
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Object] body (required):
  ///   2FA requirement
  Future<Response> v1GroupsSettingsRequire2faPutWithHttpInfo(Object body,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/settings/require-2fa';

    // ignore: prefer_final_locals
    Object? postBody = body;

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

  /// Update Group 2FA Requirement
  ///
  /// Parameters:
  ///
  /// * [Object] body (required):
  ///   2FA requirement
  Future<void> v1GroupsSettingsRequire2faPut(Object body,) async {
    final response = await v1GroupsSettingsRequire2faPutWithHttpInfo(body,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Group Storage Usage
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1GroupsStorageGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/storage';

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

  /// Get Group Storage Usage
  Future<RepoGroupStorageInfo?> v1GroupsStorageGet() async {
    final response = await v1GroupsStorageGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoGroupStorageInfo',) as RepoGroupStorageInfo;
    
    }
    return null;
  }

  /// Update Group Storage Limit
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [RepoGroupStorageLimitUpdate] repoGroupStorageLimitUpdate (required):
  ///   Storage Limit
  Future<Response> v1GroupsStoragePutWithHttpInfo(RepoGroupStorageLimitUpdate repoGroupStorageLimitUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/groups/storage';

    // ignore: prefer_final_locals
    Object? postBody = repoGroupStorageLimitUpdate;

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

  /// Update Group Storage Limit
  ///
  /// Parameters:
  ///
  /// * [RepoGroupStorageLimitUpdate] repoGroupStorageLimitUpdate (required):
  ///   Storage Limit
  Future<RepoGroupStorageInfo?> v1GroupsStoragePut(RepoGroupStorageLimitUpdate repoGroupStorageLimitUpdate,) async {
    final response = await v1GroupsStoragePutWithHttpInfo(repoGroupStorageLimitUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoGroupStorageInfo',) as RepoGroupStorageInfo;
    
    }
    return null;
  }
}
