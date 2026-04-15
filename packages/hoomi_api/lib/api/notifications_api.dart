//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class NotificationsApi {
  NotificationsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get All User Notifications
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   Page number
  ///
  /// * [int] limit:
  ///   Items per page
  Future<Response> v1NotificationsGetWithHttpInfo({ int? page, int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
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

  /// Get All User Notifications
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   Page number
  ///
  /// * [int] limit:
  ///   Items per page
  Future<List<RepoUserNotificationOut>?> v1NotificationsGet({ int? page, int? limit, }) async {
    final response = await v1NotificationsGetWithHttpInfo( page: page, limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoUserNotificationOut>') as List)
        .cast<RepoUserNotificationOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete Notification
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Notification ID
  Future<Response> v1NotificationsIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/{id}'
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

  /// Delete Notification
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Notification ID
  Future<void> v1NotificationsIdDelete(String id,) async {
    final response = await v1NotificationsIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Clear Notification Log
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1NotificationsLogDeleteWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/log';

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

  /// Clear Notification Log
  Future<void> v1NotificationsLogDelete() async {
    final response = await v1NotificationsLogDeleteWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Notification Log
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] topic:
  ///   Filter by event topic
  ///
  /// * [String] status:
  ///   Filter by status
  ///
  /// * [int] limit:
  ///   Max results
  Future<Response> v1NotificationsLogGetWithHttpInfo({ String? topic, String? status, int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/log';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (topic != null) {
      queryParams.addAll(_queryParams('', 'topic', topic));
    }
    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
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

  /// Get Notification Log
  ///
  /// Parameters:
  ///
  /// * [String] topic:
  ///   Filter by event topic
  ///
  /// * [String] status:
  ///   Filter by status
  ///
  /// * [int] limit:
  ///   Max results
  Future<List<RepoNotificationLogOut>?> v1NotificationsLogGet({ String? topic, String? status, int? limit, }) async {
    final response = await v1NotificationsLogGetWithHttpInfo( topic: topic, status: status, limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoNotificationLogOut>') as List)
        .cast<RepoNotificationLogOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Mark All Notifications as Read
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1NotificationsMarkAllReadPostWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/mark-all-read';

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

  /// Mark All Notifications as Read
  Future<void> v1NotificationsMarkAllReadPost() async {
    final response = await v1NotificationsMarkAllReadPostWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get Notification Preferences
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1NotificationsPreferencesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/preferences';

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

  /// Get Notification Preferences
  Future<List<RepoNotificationPreferenceOut>?> v1NotificationsPreferencesGet() async {
    final response = await v1NotificationsPreferencesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoNotificationPreferenceOut>') as List)
        .cast<RepoNotificationPreferenceOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Update Notification Preferences
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1NotificationPreferencesBulkUpdate] v1NotificationPreferencesBulkUpdate (required):
  ///   Preferences Data
  Future<Response> v1NotificationsPreferencesPutWithHttpInfo(V1NotificationPreferencesBulkUpdate v1NotificationPreferencesBulkUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/preferences';

    // ignore: prefer_final_locals
    Object? postBody = v1NotificationPreferencesBulkUpdate;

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

  /// Update Notification Preferences
  ///
  /// Parameters:
  ///
  /// * [V1NotificationPreferencesBulkUpdate] v1NotificationPreferencesBulkUpdate (required):
  ///   Preferences Data
  Future<List<RepoNotificationPreferenceOut>?> v1NotificationsPreferencesPut(V1NotificationPreferencesBulkUpdate v1NotificationPreferencesBulkUpdate,) async {
    final response = await v1NotificationsPreferencesPutWithHttpInfo(v1NotificationPreferencesBulkUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoNotificationPreferenceOut>') as List)
        .cast<RepoNotificationPreferenceOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get Notification Triggers
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1NotificationsTriggersGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/triggers';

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

  /// Get Notification Triggers
  Future<List<RepoNotificationTriggerOut>?> v1NotificationsTriggersGet() async {
    final response = await v1NotificationsTriggersGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoNotificationTriggerOut>') as List)
        .cast<RepoNotificationTriggerOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Update Notification Triggers
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [V1NotificationTriggersBulkUpdate] v1NotificationTriggersBulkUpdate (required):
  ///   Triggers Data
  Future<Response> v1NotificationsTriggersPutWithHttpInfo(V1NotificationTriggersBulkUpdate v1NotificationTriggersBulkUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/triggers';

    // ignore: prefer_final_locals
    Object? postBody = v1NotificationTriggersBulkUpdate;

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

  /// Update Notification Triggers
  ///
  /// Parameters:
  ///
  /// * [V1NotificationTriggersBulkUpdate] v1NotificationTriggersBulkUpdate (required):
  ///   Triggers Data
  Future<List<RepoNotificationTriggerOut>?> v1NotificationsTriggersPut(V1NotificationTriggersBulkUpdate v1NotificationTriggersBulkUpdate,) async {
    final response = await v1NotificationsTriggersPutWithHttpInfo(v1NotificationTriggersBulkUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoNotificationTriggerOut>') as List)
        .cast<RepoNotificationTriggerOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Get Unread Notification Count
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1NotificationsUnreadCountGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/notifications/unread-count';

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

  /// Get Unread Notification Count
  Future<RepoUnreadCount?> v1NotificationsUnreadCountGet() async {
    final response = await v1NotificationsUnreadCountGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoUnreadCount',) as RepoUnreadCount;
    
    }
    return null;
  }
}
