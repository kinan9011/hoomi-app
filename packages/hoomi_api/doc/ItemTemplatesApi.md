# hoomi_api.api.ItemTemplatesApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1TemplatesGet**](ItemTemplatesApi.md#v1templatesget) | **GET** /v1/templates | Get All Item Templates
[**v1TemplatesIdCreateItemPost**](ItemTemplatesApi.md#v1templatesidcreateitempost) | **POST** /v1/templates/{id}/create-item | Create Item from Template
[**v1TemplatesIdDelete**](ItemTemplatesApi.md#v1templatesiddelete) | **DELETE** /v1/templates/{id} | Delete Item Template
[**v1TemplatesIdGet**](ItemTemplatesApi.md#v1templatesidget) | **GET** /v1/templates/{id} | Get Item Template
[**v1TemplatesIdPut**](ItemTemplatesApi.md#v1templatesidput) | **PUT** /v1/templates/{id} | Update Item Template
[**v1TemplatesPost**](ItemTemplatesApi.md#v1templatespost) | **POST** /v1/templates | Create Item Template


# **v1TemplatesGet**
> List<RepoItemTemplateSummary> v1TemplatesGet()

Get All Item Templates

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemTemplatesApi();

try {
    final result = api_instance.v1TemplatesGet();
    print(result);
} catch (e) {
    print('Exception when calling ItemTemplatesApi->v1TemplatesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoItemTemplateSummary>**](RepoItemTemplateSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TemplatesIdCreateItemPost**
> RepoItemOut v1TemplatesIdCreateItemPost(id, v1ItemTemplateCreateItemRequest)

Create Item from Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemTemplatesApi();
final id = id_example; // String | Template ID
final v1ItemTemplateCreateItemRequest = V1ItemTemplateCreateItemRequest(); // V1ItemTemplateCreateItemRequest | Item Data

try {
    final result = api_instance.v1TemplatesIdCreateItemPost(id, v1ItemTemplateCreateItemRequest);
    print(result);
} catch (e) {
    print('Exception when calling ItemTemplatesApi->v1TemplatesIdCreateItemPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Template ID | 
 **v1ItemTemplateCreateItemRequest** | [**V1ItemTemplateCreateItemRequest**](V1ItemTemplateCreateItemRequest.md)| Item Data | 

### Return type

[**RepoItemOut**](RepoItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TemplatesIdDelete**
> v1TemplatesIdDelete(id)

Delete Item Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemTemplatesApi();
final id = id_example; // String | Template ID

try {
    api_instance.v1TemplatesIdDelete(id);
} catch (e) {
    print('Exception when calling ItemTemplatesApi->v1TemplatesIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Template ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TemplatesIdGet**
> RepoItemTemplateOut v1TemplatesIdGet(id)

Get Item Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemTemplatesApi();
final id = id_example; // String | Template ID

try {
    final result = api_instance.v1TemplatesIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ItemTemplatesApi->v1TemplatesIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Template ID | 

### Return type

[**RepoItemTemplateOut**](RepoItemTemplateOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TemplatesIdPut**
> RepoItemTemplateOut v1TemplatesIdPut(id, repoItemTemplateUpdate)

Update Item Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemTemplatesApi();
final id = id_example; // String | Template ID
final repoItemTemplateUpdate = RepoItemTemplateUpdate(); // RepoItemTemplateUpdate | Template Data

try {
    final result = api_instance.v1TemplatesIdPut(id, repoItemTemplateUpdate);
    print(result);
} catch (e) {
    print('Exception when calling ItemTemplatesApi->v1TemplatesIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Template ID | 
 **repoItemTemplateUpdate** | [**RepoItemTemplateUpdate**](RepoItemTemplateUpdate.md)| Template Data | 

### Return type

[**RepoItemTemplateOut**](RepoItemTemplateOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TemplatesPost**
> RepoItemTemplateOut v1TemplatesPost(repoItemTemplateCreate)

Create Item Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemTemplatesApi();
final repoItemTemplateCreate = RepoItemTemplateCreate(); // RepoItemTemplateCreate | Template Data

try {
    final result = api_instance.v1TemplatesPost(repoItemTemplateCreate);
    print(result);
} catch (e) {
    print('Exception when calling ItemTemplatesApi->v1TemplatesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoItemTemplateCreate** | [**RepoItemTemplateCreate**](RepoItemTemplateCreate.md)| Template Data | 

### Return type

[**RepoItemTemplateOut**](RepoItemTemplateOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

