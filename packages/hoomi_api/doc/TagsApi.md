# hoomi_api.api.TagsApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1TagsGet**](TagsApi.md#v1tagsget) | **GET** /v1/tags | Get All Tags
[**v1TagsIdDelete**](TagsApi.md#v1tagsiddelete) | **DELETE** /v1/tags/{id} | Delete Tag
[**v1TagsIdGet**](TagsApi.md#v1tagsidget) | **GET** /v1/tags/{id} | Get Tag
[**v1TagsIdPut**](TagsApi.md#v1tagsidput) | **PUT** /v1/tags/{id} | Update Tag
[**v1TagsPost**](TagsApi.md#v1tagspost) | **POST** /v1/tags | Create Tag


# **v1TagsGet**
> List<RepoTagOut> v1TagsGet()

Get All Tags

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = TagsApi();

try {
    final result = api_instance.v1TagsGet();
    print(result);
} catch (e) {
    print('Exception when calling TagsApi->v1TagsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoTagOut>**](RepoTagOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TagsIdDelete**
> v1TagsIdDelete(id)

Delete Tag

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = TagsApi();
final id = id_example; // String | Tag ID

try {
    api_instance.v1TagsIdDelete(id);
} catch (e) {
    print('Exception when calling TagsApi->v1TagsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Tag ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TagsIdGet**
> RepoTagOut v1TagsIdGet(id)

Get Tag

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = TagsApi();
final id = id_example; // String | Tag ID

try {
    final result = api_instance.v1TagsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling TagsApi->v1TagsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Tag ID | 

### Return type

[**RepoTagOut**](RepoTagOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TagsIdPut**
> RepoTagOut v1TagsIdPut(id)

Update Tag

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = TagsApi();
final id = id_example; // String | Tag ID

try {
    final result = api_instance.v1TagsIdPut(id);
    print(result);
} catch (e) {
    print('Exception when calling TagsApi->v1TagsIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Tag ID | 

### Return type

[**RepoTagOut**](RepoTagOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TagsPost**
> RepoTagSummary v1TagsPost(repoTagCreate)

Create Tag

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = TagsApi();
final repoTagCreate = RepoTagCreate(); // RepoTagCreate | Tag Data

try {
    final result = api_instance.v1TagsPost(repoTagCreate);
    print(result);
} catch (e) {
    print('Exception when calling TagsApi->v1TagsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoTagCreate** | [**RepoTagCreate**](RepoTagCreate.md)| Tag Data | 

### Return type

[**RepoTagSummary**](RepoTagSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

