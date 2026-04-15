# hoomi_api.api.ShoppingApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ShoppingAnalyticsFrequencyGet**](ShoppingApi.md#v1shoppinganalyticsfrequencyget) | **GET** /v1/shopping/analytics/frequency | Get Shopping Purchase Frequency
[**v1ShoppingAnalyticsSeasonalGet**](ShoppingApi.md#v1shoppinganalyticsseasonalget) | **GET** /v1/shopping/analytics/seasonal | Get Seasonal Shopping Suggestions
[**v1ShoppingAnalyticsSpendingGet**](ShoppingApi.md#v1shoppinganalyticsspendingget) | **GET** /v1/shopping/analytics/spending | Get Shopping Spending Overview
[**v1ShoppingItemsIdMovePatch**](ShoppingApi.md#v1shoppingitemsidmovepatch) | **PATCH** /v1/shopping/items/{id}/move | Move Shopping Item to Another List
[**v1ShoppingItemsIdPhotoDelete**](ShoppingApi.md#v1shoppingitemsidphotodelete) | **DELETE** /v1/shopping/items/{id}/photo | Delete Shopping Item Photo
[**v1ShoppingItemsIdPhotoGet**](ShoppingApi.md#v1shoppingitemsidphotoget) | **GET** /v1/shopping/items/{id}/photo | Serve Shopping Item Photo
[**v1ShoppingItemsIdPhotoPost**](ShoppingApi.md#v1shoppingitemsidphotopost) | **POST** /v1/shopping/items/{id}/photo | Upload Shopping Item Photo
[**v1ShoppingListsFromTemplateIdPost**](ShoppingApi.md#v1shoppinglistsfromtemplateidpost) | **POST** /v1/shopping/lists/from-template/{id} | Create Shopping List from Template
[**v1ShoppingListsGet**](ShoppingApi.md#v1shoppinglistsget) | **GET** /v1/shopping/lists | Get All Shopping Lists
[**v1ShoppingListsIdArchivePatch**](ShoppingApi.md#v1shoppinglistsidarchivepatch) | **PATCH** /v1/shopping/lists/{id}/archive | Archive Shopping List
[**v1ShoppingListsIdCompletePatch**](ShoppingApi.md#v1shoppinglistsidcompletepatch) | **PATCH** /v1/shopping/lists/{id}/complete | Complete Shopping List
[**v1ShoppingListsIdDelete**](ShoppingApi.md#v1shoppinglistsiddelete) | **DELETE** /v1/shopping/lists/{id} | Delete Shopping List
[**v1ShoppingListsIdGet**](ShoppingApi.md#v1shoppinglistsidget) | **GET** /v1/shopping/lists/{id} | Get Shopping List
[**v1ShoppingListsIdNewItemsGet**](ShoppingApi.md#v1shoppinglistsidnewitemsget) | **GET** /v1/shopping/lists/{id}/new-items | Get New Items Since Template
[**v1ShoppingListsIdPut**](ShoppingApi.md#v1shoppinglistsidput) | **PUT** /v1/shopping/lists/{id} | Update Shopping List
[**v1ShoppingListsIdSaveAsTemplatePost**](ShoppingApi.md#v1shoppinglistsidsaveastemplatepost) | **POST** /v1/shopping/lists/{id}/save-as-template | Save Shopping List as Template
[**v1ShoppingListsIdSyncItemsPatch**](ShoppingApi.md#v1shoppinglistsidsyncitemspatch) | **PATCH** /v1/shopping/lists/{id}/sync-items | Sync Items to Template
[**v1ShoppingListsIdUnlinkedItemsGet**](ShoppingApi.md#v1shoppinglistsidunlinkeditemsget) | **GET** /v1/shopping/lists/{id}/unlinked-items | Get Unlinked Shopping Items
[**v1ShoppingListsListIdItemsGet**](ShoppingApi.md#v1shoppinglistslistiditemsget) | **GET** /v1/shopping/lists/{list_id}/items | Get All Shopping Items
[**v1ShoppingListsListIdItemsIdDelete**](ShoppingApi.md#v1shoppinglistslistiditemsiddelete) | **DELETE** /v1/shopping/lists/{list_id}/items/{id} | Delete Shopping Item
[**v1ShoppingListsListIdItemsIdGet**](ShoppingApi.md#v1shoppinglistslistiditemsidget) | **GET** /v1/shopping/lists/{list_id}/items/{id} | Get Shopping Item
[**v1ShoppingListsListIdItemsIdPut**](ShoppingApi.md#v1shoppinglistslistiditemsidput) | **PUT** /v1/shopping/lists/{list_id}/items/{id} | Update Shopping Item
[**v1ShoppingListsListIdItemsIdTogglePatch**](ShoppingApi.md#v1shoppinglistslistiditemsidtogglepatch) | **PATCH** /v1/shopping/lists/{list_id}/items/{id}/toggle | Toggle Shopping Item Checked
[**v1ShoppingListsListIdItemsPost**](ShoppingApi.md#v1shoppinglistslistiditemspost) | **POST** /v1/shopping/lists/{list_id}/items | Create Shopping Item
[**v1ShoppingListsPost**](ShoppingApi.md#v1shoppinglistspost) | **POST** /v1/shopping/lists | Create Shopping List
[**v1ShoppingPriceHistoryGet**](ShoppingApi.md#v1shoppingpricehistoryget) | **GET** /v1/shopping/price-history | Get Shopping Price History
[**v1ShoppingStoresGet**](ShoppingApi.md#v1shoppingstoresget) | **GET** /v1/shopping/stores | Get All Stores
[**v1ShoppingStoresIdDelete**](ShoppingApi.md#v1shoppingstoresiddelete) | **DELETE** /v1/shopping/stores/{id} | Delete Store
[**v1ShoppingStoresIdGet**](ShoppingApi.md#v1shoppingstoresidget) | **GET** /v1/shopping/stores/{id} | Get Store
[**v1ShoppingStoresIdPut**](ShoppingApi.md#v1shoppingstoresidput) | **PUT** /v1/shopping/stores/{id} | Update Store
[**v1ShoppingStoresPost**](ShoppingApi.md#v1shoppingstorespost) | **POST** /v1/shopping/stores | Create Store


# **v1ShoppingAnalyticsFrequencyGet**
> RepoFrequencyResult v1ShoppingAnalyticsFrequencyGet(limit)

Get Shopping Purchase Frequency

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final limit = 56; // int | Maximum number of items to return (default 20)

try {
    final result = api_instance.v1ShoppingAnalyticsFrequencyGet(limit);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingAnalyticsFrequencyGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| Maximum number of items to return (default 20) | [optional] 

### Return type

[**RepoFrequencyResult**](RepoFrequencyResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingAnalyticsSeasonalGet**
> RepoSeasonalResult v1ShoppingAnalyticsSeasonalGet(month)

Get Seasonal Shopping Suggestions

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final month = 56; // int | Target month (1-12, defaults to current month)

try {
    final result = api_instance.v1ShoppingAnalyticsSeasonalGet(month);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingAnalyticsSeasonalGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **month** | **int**| Target month (1-12, defaults to current month) | [optional] 

### Return type

[**RepoSeasonalResult**](RepoSeasonalResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingAnalyticsSpendingGet**
> RepoSpendingOverview v1ShoppingAnalyticsSpendingGet(period, months)

Get Shopping Spending Overview

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final period = period_example; // String | Grouping period: week, month (default), year
final months = 56; // int | Number of months of history to include (default 3)

try {
    final result = api_instance.v1ShoppingAnalyticsSpendingGet(period, months);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingAnalyticsSpendingGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **period** | **String**| Grouping period: week, month (default), year | [optional] 
 **months** | **int**| Number of months of history to include (default 3) | [optional] 

### Return type

[**RepoSpendingOverview**](RepoSpendingOverview.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingItemsIdMovePatch**
> RepoShoppingItemOut v1ShoppingItemsIdMovePatch(id, body)

Move Shopping Item to Another List

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping Item ID
final body = Object(); // Object | Target List ID

try {
    final result = api_instance.v1ShoppingItemsIdMovePatch(id, body);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingItemsIdMovePatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping Item ID | 
 **body** | **Object**| Target List ID | 

### Return type

[**RepoShoppingItemOut**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingItemsIdPhotoDelete**
> RepoShoppingItemOut v1ShoppingItemsIdPhotoDelete(id)

Delete Shopping Item Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping Item ID

try {
    final result = api_instance.v1ShoppingItemsIdPhotoDelete(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingItemsIdPhotoDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping Item ID | 

### Return type

[**RepoShoppingItemOut**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingItemsIdPhotoGet**
> v1ShoppingItemsIdPhotoGet(id)

Serve Shopping Item Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping Item ID

try {
    api_instance.v1ShoppingItemsIdPhotoGet(id);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingItemsIdPhotoGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping Item ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingItemsIdPhotoPost**
> RepoShoppingItemOut v1ShoppingItemsIdPhotoPost(id, v1RecipesStepsStepIdPhotoPostRequest)

Upload Shopping Item Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping Item ID
final v1RecipesStepsStepIdPhotoPostRequest = V1RecipesStepsStepIdPhotoPostRequest(); // V1RecipesStepsStepIdPhotoPostRequest | 

try {
    final result = api_instance.v1ShoppingItemsIdPhotoPost(id, v1RecipesStepsStepIdPhotoPostRequest);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingItemsIdPhotoPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping Item ID | 
 **v1RecipesStepsStepIdPhotoPostRequest** | [**V1RecipesStepsStepIdPhotoPostRequest**](V1RecipesStepsStepIdPhotoPostRequest.md)|  | 

### Return type

[**RepoShoppingItemOut**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsFromTemplateIdPost**
> RepoShoppingListOut v1ShoppingListsFromTemplateIdPost(id)

Create Shopping List from Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Template ID

try {
    final result = api_instance.v1ShoppingListsFromTemplateIdPost(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsFromTemplateIdPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Template ID | 

### Return type

[**RepoShoppingListOut**](RepoShoppingListOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsGet**
> List<RepoShoppingListOut> v1ShoppingListsGet(status)

Get All Shopping Lists

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final status = status_example; // String | Filter by status

try {
    final result = api_instance.v1ShoppingListsGet(status);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | **String**| Filter by status | [optional] 

### Return type

[**List<RepoShoppingListOut>**](RepoShoppingListOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdArchivePatch**
> RepoShoppingListOut v1ShoppingListsIdArchivePatch(id)

Archive Shopping List

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID

try {
    final result = api_instance.v1ShoppingListsIdArchivePatch(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdArchivePatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 

### Return type

[**RepoShoppingListOut**](RepoShoppingListOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdCompletePatch**
> RepoShoppingListOut v1ShoppingListsIdCompletePatch(id)

Complete Shopping List

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID

try {
    final result = api_instance.v1ShoppingListsIdCompletePatch(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdCompletePatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 

### Return type

[**RepoShoppingListOut**](RepoShoppingListOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdDelete**
> v1ShoppingListsIdDelete(id)

Delete Shopping List

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID

try {
    api_instance.v1ShoppingListsIdDelete(id);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdGet**
> RepoShoppingListOut v1ShoppingListsIdGet(id)

Get Shopping List

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID

try {
    final result = api_instance.v1ShoppingListsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 

### Return type

[**RepoShoppingListOut**](RepoShoppingListOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdNewItemsGet**
> List<RepoShoppingItemOut> v1ShoppingListsIdNewItemsGet(id)

Get New Items Since Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID

try {
    final result = api_instance.v1ShoppingListsIdNewItemsGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdNewItemsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 

### Return type

[**List<RepoShoppingItemOut>**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdPut**
> RepoShoppingListOut v1ShoppingListsIdPut(id, repoShoppingListUpdate)

Update Shopping List

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID
final repoShoppingListUpdate = RepoShoppingListUpdate(); // RepoShoppingListUpdate | Shopping List Data

try {
    final result = api_instance.v1ShoppingListsIdPut(id, repoShoppingListUpdate);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 
 **repoShoppingListUpdate** | [**RepoShoppingListUpdate**](RepoShoppingListUpdate.md)| Shopping List Data | 

### Return type

[**RepoShoppingListOut**](RepoShoppingListOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdSaveAsTemplatePost**
> RepoShoppingListOut v1ShoppingListsIdSaveAsTemplatePost(id, v1SaveAsTemplateRequest)

Save Shopping List as Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID
final v1SaveAsTemplateRequest = V1SaveAsTemplateRequest(); // V1SaveAsTemplateRequest | Template Data

try {
    final result = api_instance.v1ShoppingListsIdSaveAsTemplatePost(id, v1SaveAsTemplateRequest);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdSaveAsTemplatePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 
 **v1SaveAsTemplateRequest** | [**V1SaveAsTemplateRequest**](V1SaveAsTemplateRequest.md)| Template Data | 

### Return type

[**RepoShoppingListOut**](RepoShoppingListOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdSyncItemsPatch**
> v1ShoppingListsIdSyncItemsPatch(id, v1SyncItemsRequest)

Sync Items to Template

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID
final v1SyncItemsRequest = V1SyncItemsRequest(); // V1SyncItemsRequest | Item IDs to sync

try {
    api_instance.v1ShoppingListsIdSyncItemsPatch(id, v1SyncItemsRequest);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdSyncItemsPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 
 **v1SyncItemsRequest** | [**V1SyncItemsRequest**](V1SyncItemsRequest.md)| Item IDs to sync | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsIdUnlinkedItemsGet**
> List<RepoShoppingItemOut> v1ShoppingListsIdUnlinkedItemsGet(id)

Get Unlinked Shopping Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping List ID

try {
    final result = api_instance.v1ShoppingListsIdUnlinkedItemsGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsIdUnlinkedItemsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping List ID | 

### Return type

[**List<RepoShoppingItemOut>**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsListIdItemsGet**
> List<RepoShoppingItemOut> v1ShoppingListsListIdItemsGet(listId, storeId)

Get All Shopping Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final listId = listId_example; // String | Shopping List ID
final storeId = storeId_example; // String | Filter by store ID

try {
    final result = api_instance.v1ShoppingListsListIdItemsGet(listId, storeId);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsListIdItemsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listId** | **String**| Shopping List ID | 
 **storeId** | **String**| Filter by store ID | [optional] 

### Return type

[**List<RepoShoppingItemOut>**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsListIdItemsIdDelete**
> v1ShoppingListsListIdItemsIdDelete(id)

Delete Shopping Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping Item ID

try {
    api_instance.v1ShoppingListsListIdItemsIdDelete(id);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsListIdItemsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping Item ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsListIdItemsIdGet**
> RepoShoppingItemOut v1ShoppingListsListIdItemsIdGet(id)

Get Shopping Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping Item ID

try {
    final result = api_instance.v1ShoppingListsListIdItemsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsListIdItemsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping Item ID | 

### Return type

[**RepoShoppingItemOut**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsListIdItemsIdPut**
> RepoShoppingItemOut v1ShoppingListsListIdItemsIdPut(id, repoShoppingItemUpdate)

Update Shopping Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping Item ID
final repoShoppingItemUpdate = RepoShoppingItemUpdate(); // RepoShoppingItemUpdate | Shopping Item Data

try {
    final result = api_instance.v1ShoppingListsListIdItemsIdPut(id, repoShoppingItemUpdate);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsListIdItemsIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping Item ID | 
 **repoShoppingItemUpdate** | [**RepoShoppingItemUpdate**](RepoShoppingItemUpdate.md)| Shopping Item Data | 

### Return type

[**RepoShoppingItemOut**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsListIdItemsIdTogglePatch**
> RepoShoppingItemOut v1ShoppingListsListIdItemsIdTogglePatch(id)

Toggle Shopping Item Checked

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Shopping Item ID

try {
    final result = api_instance.v1ShoppingListsListIdItemsIdTogglePatch(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsListIdItemsIdTogglePatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Shopping Item ID | 

### Return type

[**RepoShoppingItemOut**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsListIdItemsPost**
> RepoShoppingItemOut v1ShoppingListsListIdItemsPost(listId, repoShoppingItemCreate)

Create Shopping Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final listId = listId_example; // String | Shopping List ID
final repoShoppingItemCreate = RepoShoppingItemCreate(); // RepoShoppingItemCreate | Shopping Item Data

try {
    final result = api_instance.v1ShoppingListsListIdItemsPost(listId, repoShoppingItemCreate);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsListIdItemsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **listId** | **String**| Shopping List ID | 
 **repoShoppingItemCreate** | [**RepoShoppingItemCreate**](RepoShoppingItemCreate.md)| Shopping Item Data | 

### Return type

[**RepoShoppingItemOut**](RepoShoppingItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingListsPost**
> RepoShoppingListOut v1ShoppingListsPost(repoShoppingListCreate)

Create Shopping List

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final repoShoppingListCreate = RepoShoppingListCreate(); // RepoShoppingListCreate | Shopping List Data

try {
    final result = api_instance.v1ShoppingListsPost(repoShoppingListCreate);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingListsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoShoppingListCreate** | [**RepoShoppingListCreate**](RepoShoppingListCreate.md)| Shopping List Data | 

### Return type

[**RepoShoppingListOut**](RepoShoppingListOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingPriceHistoryGet**
> List<RepoShoppingPriceHistoryOut> v1ShoppingPriceHistoryGet(foodItemId, suppliesItemId, storeId)

Get Shopping Price History

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final foodItemId = foodItemId_example; // String | Filter by food item ID
final suppliesItemId = suppliesItemId_example; // String | Filter by supplies item ID
final storeId = storeId_example; // String | Filter by store ID

try {
    final result = api_instance.v1ShoppingPriceHistoryGet(foodItemId, suppliesItemId, storeId);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingPriceHistoryGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **foodItemId** | **String**| Filter by food item ID | [optional] 
 **suppliesItemId** | **String**| Filter by supplies item ID | [optional] 
 **storeId** | **String**| Filter by store ID | [optional] 

### Return type

[**List<RepoShoppingPriceHistoryOut>**](RepoShoppingPriceHistoryOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingStoresGet**
> List<RepoStoreOut> v1ShoppingStoresGet()

Get All Stores

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();

try {
    final result = api_instance.v1ShoppingStoresGet();
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingStoresGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoStoreOut>**](RepoStoreOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingStoresIdDelete**
> v1ShoppingStoresIdDelete(id)

Delete Store

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Store ID

try {
    api_instance.v1ShoppingStoresIdDelete(id);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingStoresIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Store ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingStoresIdGet**
> RepoStoreOut v1ShoppingStoresIdGet(id)

Get Store

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Store ID

try {
    final result = api_instance.v1ShoppingStoresIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingStoresIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Store ID | 

### Return type

[**RepoStoreOut**](RepoStoreOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingStoresIdPut**
> RepoStoreOut v1ShoppingStoresIdPut(id, repoStoreUpdate)

Update Store

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final id = id_example; // String | Store ID
final repoStoreUpdate = RepoStoreUpdate(); // RepoStoreUpdate | Store Data

try {
    final result = api_instance.v1ShoppingStoresIdPut(id, repoStoreUpdate);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingStoresIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Store ID | 
 **repoStoreUpdate** | [**RepoStoreUpdate**](RepoStoreUpdate.md)| Store Data | 

### Return type

[**RepoStoreOut**](RepoStoreOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ShoppingStoresPost**
> RepoStoreOut v1ShoppingStoresPost(repoStoreCreate)

Create Store

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ShoppingApi();
final repoStoreCreate = RepoStoreCreate(); // RepoStoreCreate | Store Data

try {
    final result = api_instance.v1ShoppingStoresPost(repoStoreCreate);
    print(result);
} catch (e) {
    print('Exception when calling ShoppingApi->v1ShoppingStoresPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoStoreCreate** | [**RepoStoreCreate**](RepoStoreCreate.md)| Store Data | 

### Return type

[**RepoStoreOut**](RepoStoreOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

