# hoomi_api.api.NotificationsApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1NotificationsGet**](NotificationsApi.md#v1notificationsget) | **GET** /v1/notifications | Get All User Notifications
[**v1NotificationsIdDelete**](NotificationsApi.md#v1notificationsiddelete) | **DELETE** /v1/notifications/{id} | Delete Notification
[**v1NotificationsLogDelete**](NotificationsApi.md#v1notificationslogdelete) | **DELETE** /v1/notifications/log | Clear Notification Log
[**v1NotificationsLogGet**](NotificationsApi.md#v1notificationslogget) | **GET** /v1/notifications/log | Get Notification Log
[**v1NotificationsMarkAllReadPost**](NotificationsApi.md#v1notificationsmarkallreadpost) | **POST** /v1/notifications/mark-all-read | Mark All Notifications as Read
[**v1NotificationsPreferencesGet**](NotificationsApi.md#v1notificationspreferencesget) | **GET** /v1/notifications/preferences | Get Notification Preferences
[**v1NotificationsPreferencesPut**](NotificationsApi.md#v1notificationspreferencesput) | **PUT** /v1/notifications/preferences | Update Notification Preferences
[**v1NotificationsTriggersGet**](NotificationsApi.md#v1notificationstriggersget) | **GET** /v1/notifications/triggers | Get Notification Triggers
[**v1NotificationsTriggersPut**](NotificationsApi.md#v1notificationstriggersput) | **PUT** /v1/notifications/triggers | Update Notification Triggers
[**v1NotificationsUnreadCountGet**](NotificationsApi.md#v1notificationsunreadcountget) | **GET** /v1/notifications/unread-count | Get Unread Notification Count


# **v1NotificationsGet**
> List<RepoUserNotificationOut> v1NotificationsGet(page, limit)

Get All User Notifications

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();
final page = 56; // int | Page number
final limit = 56; // int | Items per page

try {
    final result = api_instance.v1NotificationsGet(page, limit);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| Page number | [optional] 
 **limit** | **int**| Items per page | [optional] 

### Return type

[**List<RepoUserNotificationOut>**](RepoUserNotificationOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsIdDelete**
> v1NotificationsIdDelete(id)

Delete Notification

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();
final id = id_example; // String | Notification ID

try {
    api_instance.v1NotificationsIdDelete(id);
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Notification ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsLogDelete**
> v1NotificationsLogDelete()

Clear Notification Log

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();

try {
    api_instance.v1NotificationsLogDelete();
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsLogDelete: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsLogGet**
> List<RepoNotificationLogOut> v1NotificationsLogGet(topic, status, limit)

Get Notification Log

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();
final topic = topic_example; // String | Filter by event topic
final status = status_example; // String | Filter by status
final limit = 56; // int | Max results

try {
    final result = api_instance.v1NotificationsLogGet(topic, status, limit);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsLogGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **topic** | **String**| Filter by event topic | [optional] 
 **status** | **String**| Filter by status | [optional] 
 **limit** | **int**| Max results | [optional] 

### Return type

[**List<RepoNotificationLogOut>**](RepoNotificationLogOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsMarkAllReadPost**
> v1NotificationsMarkAllReadPost()

Mark All Notifications as Read

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();

try {
    api_instance.v1NotificationsMarkAllReadPost();
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsMarkAllReadPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsPreferencesGet**
> List<RepoNotificationPreferenceOut> v1NotificationsPreferencesGet()

Get Notification Preferences

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();

try {
    final result = api_instance.v1NotificationsPreferencesGet();
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsPreferencesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoNotificationPreferenceOut>**](RepoNotificationPreferenceOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsPreferencesPut**
> List<RepoNotificationPreferenceOut> v1NotificationsPreferencesPut(v1NotificationPreferencesBulkUpdate)

Update Notification Preferences

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();
final v1NotificationPreferencesBulkUpdate = V1NotificationPreferencesBulkUpdate(); // V1NotificationPreferencesBulkUpdate | Preferences Data

try {
    final result = api_instance.v1NotificationsPreferencesPut(v1NotificationPreferencesBulkUpdate);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsPreferencesPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1NotificationPreferencesBulkUpdate** | [**V1NotificationPreferencesBulkUpdate**](V1NotificationPreferencesBulkUpdate.md)| Preferences Data | 

### Return type

[**List<RepoNotificationPreferenceOut>**](RepoNotificationPreferenceOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsTriggersGet**
> List<RepoNotificationTriggerOut> v1NotificationsTriggersGet()

Get Notification Triggers

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();

try {
    final result = api_instance.v1NotificationsTriggersGet();
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsTriggersGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoNotificationTriggerOut>**](RepoNotificationTriggerOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsTriggersPut**
> List<RepoNotificationTriggerOut> v1NotificationsTriggersPut(v1NotificationTriggersBulkUpdate)

Update Notification Triggers

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();
final v1NotificationTriggersBulkUpdate = V1NotificationTriggersBulkUpdate(); // V1NotificationTriggersBulkUpdate | Triggers Data

try {
    final result = api_instance.v1NotificationsTriggersPut(v1NotificationTriggersBulkUpdate);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsTriggersPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1NotificationTriggersBulkUpdate** | [**V1NotificationTriggersBulkUpdate**](V1NotificationTriggersBulkUpdate.md)| Triggers Data | 

### Return type

[**List<RepoNotificationTriggerOut>**](RepoNotificationTriggerOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotificationsUnreadCountGet**
> RepoUnreadCount v1NotificationsUnreadCountGet()

Get Unread Notification Count

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotificationsApi();

try {
    final result = api_instance.v1NotificationsUnreadCountGet();
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->v1NotificationsUnreadCountGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RepoUnreadCount**](RepoUnreadCount.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

