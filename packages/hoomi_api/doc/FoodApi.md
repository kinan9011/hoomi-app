# hoomi_api.api.FoodApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1FoodCategoriesGet**](FoodApi.md#v1foodcategoriesget) | **GET** /v1/food/categories | Get All Food Categories
[**v1FoodCategoriesIdDelete**](FoodApi.md#v1foodcategoriesiddelete) | **DELETE** /v1/food/categories/{id} | Delete Food Category
[**v1FoodCategoriesIdGet**](FoodApi.md#v1foodcategoriesidget) | **GET** /v1/food/categories/{id} | Get Food Category
[**v1FoodCategoriesIdPut**](FoodApi.md#v1foodcategoriesidput) | **PUT** /v1/food/categories/{id} | Update Food Category
[**v1FoodCategoriesPost**](FoodApi.md#v1foodcategoriespost) | **POST** /v1/food/categories | Create Food Category
[**v1FoodItemsGet**](FoodApi.md#v1fooditemsget) | **GET** /v1/food/items | Get All Food Items
[**v1FoodItemsIdConsumePatch**](FoodApi.md#v1fooditemsidconsumepatch) | **PATCH** /v1/food/items/{id}/consume | Consume Food Item
[**v1FoodItemsIdDelete**](FoodApi.md#v1fooditemsiddelete) | **DELETE** /v1/food/items/{id} | Delete Food Item
[**v1FoodItemsIdGet**](FoodApi.md#v1fooditemsidget) | **GET** /v1/food/items/{id} | Get Food Item
[**v1FoodItemsIdMarkConsumedPut**](FoodApi.md#v1fooditemsidmarkconsumedput) | **PUT** /v1/food/items/{id}/mark-consumed | Mark Food Item as Consumed
[**v1FoodItemsIdPut**](FoodApi.md#v1fooditemsidput) | **PUT** /v1/food/items/{id} | Update Food Item
[**v1FoodItemsPost**](FoodApi.md#v1fooditemspost) | **POST** /v1/food/items | Create Food Item


# **v1FoodCategoriesGet**
> List<RepoFoodCategoryOut> v1FoodCategoriesGet()

Get All Food Categories

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();

try {
    final result = api_instance.v1FoodCategoriesGet();
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodCategoriesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoFoodCategoryOut>**](RepoFoodCategoryOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodCategoriesIdDelete**
> v1FoodCategoriesIdDelete(id)

Delete Food Category

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final id = id_example; // String | Food Category ID

try {
    api_instance.v1FoodCategoriesIdDelete(id);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodCategoriesIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Food Category ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodCategoriesIdGet**
> RepoFoodCategoryOut v1FoodCategoriesIdGet(id)

Get Food Category

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final id = id_example; // String | Food Category ID

try {
    final result = api_instance.v1FoodCategoriesIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodCategoriesIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Food Category ID | 

### Return type

[**RepoFoodCategoryOut**](RepoFoodCategoryOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodCategoriesIdPut**
> RepoFoodCategoryOut v1FoodCategoriesIdPut(id, repoFoodCategoryUpdate)

Update Food Category

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final id = id_example; // String | Food Category ID
final repoFoodCategoryUpdate = RepoFoodCategoryUpdate(); // RepoFoodCategoryUpdate | Food Category Data

try {
    final result = api_instance.v1FoodCategoriesIdPut(id, repoFoodCategoryUpdate);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodCategoriesIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Food Category ID | 
 **repoFoodCategoryUpdate** | [**RepoFoodCategoryUpdate**](RepoFoodCategoryUpdate.md)| Food Category Data | 

### Return type

[**RepoFoodCategoryOut**](RepoFoodCategoryOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodCategoriesPost**
> RepoFoodCategoryOut v1FoodCategoriesPost(repoFoodCategoryCreate)

Create Food Category

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final repoFoodCategoryCreate = RepoFoodCategoryCreate(); // RepoFoodCategoryCreate | Food Category Data

try {
    final result = api_instance.v1FoodCategoriesPost(repoFoodCategoryCreate);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodCategoriesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoFoodCategoryCreate** | [**RepoFoodCategoryCreate**](RepoFoodCategoryCreate.md)| Food Category Data | 

### Return type

[**RepoFoodCategoryOut**](RepoFoodCategoryOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodItemsGet**
> RepoFoodItemPaginatedResult v1FoodItemsGet(categoryId, locationId, expired, lowStock, limit, offset)

Get All Food Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final categoryId = categoryId_example; // String | Filter by category ID
final locationId = locationId_example; // String | Filter by location ID
final expired = true; // bool | Filter expired items
final lowStock = true; // bool | Filter low stock items
final limit = 56; // int | Page size (default 12)
final offset = 56; // int | Page offset

try {
    final result = api_instance.v1FoodItemsGet(categoryId, locationId, expired, lowStock, limit, offset);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodItemsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **categoryId** | **String**| Filter by category ID | [optional] 
 **locationId** | **String**| Filter by location ID | [optional] 
 **expired** | **bool**| Filter expired items | [optional] 
 **lowStock** | **bool**| Filter low stock items | [optional] 
 **limit** | **int**| Page size (default 12) | [optional] 
 **offset** | **int**| Page offset | [optional] 

### Return type

[**RepoFoodItemPaginatedResult**](RepoFoodItemPaginatedResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodItemsIdConsumePatch**
> RepoFoodItemOut v1FoodItemsIdConsumePatch(id, repoConsumeRequest)

Consume Food Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final id = id_example; // String | Food Item ID
final repoConsumeRequest = RepoConsumeRequest(); // RepoConsumeRequest | Consume Data

try {
    final result = api_instance.v1FoodItemsIdConsumePatch(id, repoConsumeRequest);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodItemsIdConsumePatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Food Item ID | 
 **repoConsumeRequest** | [**RepoConsumeRequest**](RepoConsumeRequest.md)| Consume Data | 

### Return type

[**RepoFoodItemOut**](RepoFoodItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodItemsIdDelete**
> v1FoodItemsIdDelete(id)

Delete Food Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final id = id_example; // String | Food Item ID

try {
    api_instance.v1FoodItemsIdDelete(id);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodItemsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Food Item ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodItemsIdGet**
> RepoFoodItemOut v1FoodItemsIdGet(id)

Get Food Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final id = id_example; // String | Food Item ID

try {
    final result = api_instance.v1FoodItemsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodItemsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Food Item ID | 

### Return type

[**RepoFoodItemOut**](RepoFoodItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodItemsIdMarkConsumedPut**
> RepoFoodItemOut v1FoodItemsIdMarkConsumedPut(id)

Mark Food Item as Consumed

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final id = id_example; // String | Food Item ID

try {
    final result = api_instance.v1FoodItemsIdMarkConsumedPut(id);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodItemsIdMarkConsumedPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Food Item ID | 

### Return type

[**RepoFoodItemOut**](RepoFoodItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodItemsIdPut**
> RepoFoodItemOut v1FoodItemsIdPut(id, repoFoodItemUpdate)

Update Food Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final id = id_example; // String | Food Item ID
final repoFoodItemUpdate = RepoFoodItemUpdate(); // RepoFoodItemUpdate | Food Item Data

try {
    final result = api_instance.v1FoodItemsIdPut(id, repoFoodItemUpdate);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodItemsIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Food Item ID | 
 **repoFoodItemUpdate** | [**RepoFoodItemUpdate**](RepoFoodItemUpdate.md)| Food Item Data | 

### Return type

[**RepoFoodItemOut**](RepoFoodItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1FoodItemsPost**
> RepoFoodItemOut v1FoodItemsPost(repoFoodItemCreate)

Create Food Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FoodApi();
final repoFoodItemCreate = RepoFoodItemCreate(); // RepoFoodItemCreate | Food Item Data

try {
    final result = api_instance.v1FoodItemsPost(repoFoodItemCreate);
    print(result);
} catch (e) {
    print('Exception when calling FoodApi->v1FoodItemsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoFoodItemCreate** | [**RepoFoodItemCreate**](RepoFoodItemCreate.md)| Food Item Data | 

### Return type

[**RepoFoodItemOut**](RepoFoodItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

