# hoomi_api.api.APIKeysApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ApiKeysGet**](APIKeysApi.md#v1apikeysget) | **GET** /v1/api-keys | Get all API keys
[**v1ApiKeysIdDelete**](APIKeysApi.md#v1apikeysiddelete) | **DELETE** /v1/api-keys/{id} | Delete an API key
[**v1ApiKeysIdPut**](APIKeysApi.md#v1apikeysidput) | **PUT** /v1/api-keys/{id} | Update an API key
[**v1ApiKeysPost**](APIKeysApi.md#v1apikeyspost) | **POST** /v1/api-keys | Create an API key


# **v1ApiKeysGet**
> List<RepoApiKeyOut> v1ApiKeysGet()

Get all API keys

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = APIKeysApi();

try {
    final result = api_instance.v1ApiKeysGet();
    print(result);
} catch (e) {
    print('Exception when calling APIKeysApi->v1ApiKeysGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoApiKeyOut>**](RepoApiKeyOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ApiKeysIdDelete**
> v1ApiKeysIdDelete(id)

Delete an API key

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = APIKeysApi();
final id = id_example; // String | API key ID

try {
    api_instance.v1ApiKeysIdDelete(id);
} catch (e) {
    print('Exception when calling APIKeysApi->v1ApiKeysIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| API key ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ApiKeysIdPut**
> RepoApiKeyOut v1ApiKeysIdPut(id, v1ApiKeyUpdateRequest)

Update an API key

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = APIKeysApi();
final id = id_example; // String | API key ID
final v1ApiKeyUpdateRequest = V1ApiKeyUpdateRequest(); // V1ApiKeyUpdateRequest | API key details

try {
    final result = api_instance.v1ApiKeysIdPut(id, v1ApiKeyUpdateRequest);
    print(result);
} catch (e) {
    print('Exception when calling APIKeysApi->v1ApiKeysIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| API key ID | 
 **v1ApiKeyUpdateRequest** | [**V1ApiKeyUpdateRequest**](V1ApiKeyUpdateRequest.md)| API key details | 

### Return type

[**RepoApiKeyOut**](RepoApiKeyOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ApiKeysPost**
> RepoApiKeyCreateResult v1ApiKeysPost(v1ApiKeyCreateRequest)

Create an API key

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = APIKeysApi();
final v1ApiKeyCreateRequest = V1ApiKeyCreateRequest(); // V1ApiKeyCreateRequest | API key details

try {
    final result = api_instance.v1ApiKeysPost(v1ApiKeyCreateRequest);
    print(result);
} catch (e) {
    print('Exception when calling APIKeysApi->v1ApiKeysPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1ApiKeyCreateRequest** | [**V1ApiKeyCreateRequest**](V1ApiKeyCreateRequest.md)| API key details | 

### Return type

[**RepoApiKeyCreateResult**](RepoApiKeyCreateResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

