# hoomi_api.api.SharingApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1SharedTokenGet**](SharingApi.md#v1sharedtokenget) | **GET** /v1/shared/{token} | Get shared inventory
[**v1SharesGet**](SharingApi.md#v1sharesget) | **GET** /v1/shares | Get all share links
[**v1SharesIdDelete**](SharingApi.md#v1sharesiddelete) | **DELETE** /v1/shares/{id} | Delete share link
[**v1SharesPost**](SharingApi.md#v1sharespost) | **POST** /v1/shares | Create share link


# **v1SharedTokenGet**
> RepoPaginationResultRepoItemSummary v1SharedTokenGet(token)

Get shared inventory

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = SharingApi();
final token = token_example; // String | Share token

try {
    final result = api_instance.v1SharedTokenGet(token);
    print(result);
} catch (e) {
    print('Exception when calling SharingApi->v1SharedTokenGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **token** | **String**| Share token | 

### Return type

[**RepoPaginationResultRepoItemSummary**](RepoPaginationResultRepoItemSummary.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SharesGet**
> List<RepoItemShareOut> v1SharesGet()

Get all share links

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SharingApi();

try {
    final result = api_instance.v1SharesGet();
    print(result);
} catch (e) {
    print('Exception when calling SharingApi->v1SharesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoItemShareOut>**](RepoItemShareOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SharesIdDelete**
> v1SharesIdDelete(id)

Delete share link

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SharingApi();
final id = id_example; // String | Share ID

try {
    api_instance.v1SharesIdDelete(id);
} catch (e) {
    print('Exception when calling SharingApi->v1SharesIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Share ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SharesPost**
> RepoItemShareOut v1SharesPost(repoItemShareCreate)

Create share link

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SharingApi();
final repoItemShareCreate = RepoItemShareCreate(); // RepoItemShareCreate | Share options

try {
    final result = api_instance.v1SharesPost(repoItemShareCreate);
    print(result);
} catch (e) {
    print('Exception when calling SharingApi->v1SharesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoItemShareCreate** | [**RepoItemShareCreate**](RepoItemShareCreate.md)| Share options | 

### Return type

[**RepoItemShareOut**](RepoItemShareOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

