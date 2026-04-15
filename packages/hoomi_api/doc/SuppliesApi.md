# hoomi_api.api.SuppliesApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1SuppliesItemsGet**](SuppliesApi.md#v1suppliesitemsget) | **GET** /v1/supplies/items | Get All Supplies Items
[**v1SuppliesItemsIdDelete**](SuppliesApi.md#v1suppliesitemsiddelete) | **DELETE** /v1/supplies/items/{id} | Delete Supplies Item
[**v1SuppliesItemsIdGet**](SuppliesApi.md#v1suppliesitemsidget) | **GET** /v1/supplies/items/{id} | Get Supplies Item
[**v1SuppliesItemsIdPut**](SuppliesApi.md#v1suppliesitemsidput) | **PUT** /v1/supplies/items/{id} | Update Supplies Item
[**v1SuppliesItemsIdRestockPatch**](SuppliesApi.md#v1suppliesitemsidrestockpatch) | **PATCH** /v1/supplies/items/{id}/restock | Restock Supplies Item
[**v1SuppliesItemsPost**](SuppliesApi.md#v1suppliesitemspost) | **POST** /v1/supplies/items | Create Supplies Item


# **v1SuppliesItemsGet**
> RepoSuppliesItemPaginatedResult v1SuppliesItemsGet(categoryId, locationId, lowStock, limit, offset)

Get All Supplies Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SuppliesApi();
final categoryId = categoryId_example; // String | Filter by category ID
final locationId = locationId_example; // String | Filter by location ID
final lowStock = true; // bool | Filter low stock items
final limit = 56; // int | Page size (default 12)
final offset = 56; // int | Page offset

try {
    final result = api_instance.v1SuppliesItemsGet(categoryId, locationId, lowStock, limit, offset);
    print(result);
} catch (e) {
    print('Exception when calling SuppliesApi->v1SuppliesItemsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **categoryId** | **String**| Filter by category ID | [optional] 
 **locationId** | **String**| Filter by location ID | [optional] 
 **lowStock** | **bool**| Filter low stock items | [optional] 
 **limit** | **int**| Page size (default 12) | [optional] 
 **offset** | **int**| Page offset | [optional] 

### Return type

[**RepoSuppliesItemPaginatedResult**](RepoSuppliesItemPaginatedResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SuppliesItemsIdDelete**
> v1SuppliesItemsIdDelete(id)

Delete Supplies Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SuppliesApi();
final id = id_example; // String | Supplies Item ID

try {
    api_instance.v1SuppliesItemsIdDelete(id);
} catch (e) {
    print('Exception when calling SuppliesApi->v1SuppliesItemsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Supplies Item ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SuppliesItemsIdGet**
> RepoSuppliesItemOut v1SuppliesItemsIdGet(id)

Get Supplies Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SuppliesApi();
final id = id_example; // String | Supplies Item ID

try {
    final result = api_instance.v1SuppliesItemsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling SuppliesApi->v1SuppliesItemsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Supplies Item ID | 

### Return type

[**RepoSuppliesItemOut**](RepoSuppliesItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SuppliesItemsIdPut**
> RepoSuppliesItemOut v1SuppliesItemsIdPut(id, repoSuppliesItemUpdate)

Update Supplies Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SuppliesApi();
final id = id_example; // String | Supplies Item ID
final repoSuppliesItemUpdate = RepoSuppliesItemUpdate(); // RepoSuppliesItemUpdate | Supplies Item Data

try {
    final result = api_instance.v1SuppliesItemsIdPut(id, repoSuppliesItemUpdate);
    print(result);
} catch (e) {
    print('Exception when calling SuppliesApi->v1SuppliesItemsIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Supplies Item ID | 
 **repoSuppliesItemUpdate** | [**RepoSuppliesItemUpdate**](RepoSuppliesItemUpdate.md)| Supplies Item Data | 

### Return type

[**RepoSuppliesItemOut**](RepoSuppliesItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SuppliesItemsIdRestockPatch**
> RepoSuppliesItemOut v1SuppliesItemsIdRestockPatch(id, repoConsumeRequest)

Restock Supplies Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SuppliesApi();
final id = id_example; // String | Supplies Item ID
final repoConsumeRequest = RepoConsumeRequest(); // RepoConsumeRequest | Restock Data

try {
    final result = api_instance.v1SuppliesItemsIdRestockPatch(id, repoConsumeRequest);
    print(result);
} catch (e) {
    print('Exception when calling SuppliesApi->v1SuppliesItemsIdRestockPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Supplies Item ID | 
 **repoConsumeRequest** | [**RepoConsumeRequest**](RepoConsumeRequest.md)| Restock Data | 

### Return type

[**RepoSuppliesItemOut**](RepoSuppliesItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SuppliesItemsPost**
> RepoSuppliesItemOut v1SuppliesItemsPost(repoSuppliesItemCreate)

Create Supplies Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SuppliesApi();
final repoSuppliesItemCreate = RepoSuppliesItemCreate(); // RepoSuppliesItemCreate | Supplies Item Data

try {
    final result = api_instance.v1SuppliesItemsPost(repoSuppliesItemCreate);
    print(result);
} catch (e) {
    print('Exception when calling SuppliesApi->v1SuppliesItemsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoSuppliesItemCreate** | [**RepoSuppliesItemCreate**](RepoSuppliesItemCreate.md)| Supplies Item Data | 

### Return type

[**RepoSuppliesItemOut**](RepoSuppliesItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

