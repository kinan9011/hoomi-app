# hoomi_api.api.NotifiersApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1NotifiersGet**](NotifiersApi.md#v1notifiersget) | **GET** /v1/notifiers | Get Notifiers
[**v1NotifiersIdDelete**](NotifiersApi.md#v1notifiersiddelete) | **DELETE** /v1/notifiers/{id} | Delete a Notifier
[**v1NotifiersIdPut**](NotifiersApi.md#v1notifiersidput) | **PUT** /v1/notifiers/{id} | Update Notifier
[**v1NotifiersPost**](NotifiersApi.md#v1notifierspost) | **POST** /v1/notifiers | Create Notifier
[**v1NotifiersTestPost**](NotifiersApi.md#v1notifierstestpost) | **POST** /v1/notifiers/test | Test Notifier


# **v1NotifiersGet**
> List<RepoNotifierOut> v1NotifiersGet()

Get Notifiers

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotifiersApi();

try {
    final result = api_instance.v1NotifiersGet();
    print(result);
} catch (e) {
    print('Exception when calling NotifiersApi->v1NotifiersGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoNotifierOut>**](RepoNotifierOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotifiersIdDelete**
> v1NotifiersIdDelete(id)

Delete a Notifier

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotifiersApi();
final id = id_example; // String | Notifier ID

try {
    api_instance.v1NotifiersIdDelete(id);
} catch (e) {
    print('Exception when calling NotifiersApi->v1NotifiersIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Notifier ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotifiersIdPut**
> RepoNotifierOut v1NotifiersIdPut(id, repoNotifierUpdate)

Update Notifier

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotifiersApi();
final id = id_example; // String | Notifier ID
final repoNotifierUpdate = RepoNotifierUpdate(); // RepoNotifierUpdate | Notifier Data

try {
    final result = api_instance.v1NotifiersIdPut(id, repoNotifierUpdate);
    print(result);
} catch (e) {
    print('Exception when calling NotifiersApi->v1NotifiersIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Notifier ID | 
 **repoNotifierUpdate** | [**RepoNotifierUpdate**](RepoNotifierUpdate.md)| Notifier Data | 

### Return type

[**RepoNotifierOut**](RepoNotifierOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotifiersPost**
> RepoNotifierOut v1NotifiersPost(repoNotifierCreate)

Create Notifier

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotifiersApi();
final repoNotifierCreate = RepoNotifierCreate(); // RepoNotifierCreate | Notifier Data

try {
    final result = api_instance.v1NotifiersPost(repoNotifierCreate);
    print(result);
} catch (e) {
    print('Exception when calling NotifiersApi->v1NotifiersPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoNotifierCreate** | [**RepoNotifierCreate**](RepoNotifierCreate.md)| Notifier Data | 

### Return type

[**RepoNotifierOut**](RepoNotifierOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1NotifiersTestPost**
> v1NotifiersTestPost(url)

Test Notifier

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = NotifiersApi();
final url = url_example; // String | URL

try {
    api_instance.v1NotifiersTestPost(url);
} catch (e) {
    print('Exception when calling NotifiersApi->v1NotifiersTestPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **url** | **String**| URL | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

