# hoomi_api.api.ItemsApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1AssetsIdGet**](ItemsApi.md#v1assetsidget) | **GET** /v1/assets/{id} | Get Item by Asset ID
[**v1ItemsBulkEditPost**](ItemsApi.md#v1itemsbulkeditpost) | **POST** /v1/items/bulk-edit | Bulk Edit Items
[**v1ItemsExportGet**](ItemsApi.md#v1itemsexportget) | **GET** /v1/items/export | Export Items
[**v1ItemsFieldsGet**](ItemsApi.md#v1itemsfieldsget) | **GET** /v1/items/fields | Get All Custom Field Names
[**v1ItemsFieldsValuesGet**](ItemsApi.md#v1itemsfieldsvaluesget) | **GET** /v1/items/fields/values | Get All Custom Field Values
[**v1ItemsGet**](ItemsApi.md#v1itemsget) | **GET** /v1/items | Query All Items
[**v1ItemsIdActivityGet**](ItemsApi.md#v1itemsidactivityget) | **GET** /v1/items/{id}/activity | Get Item Activity Log
[**v1ItemsIdDelete**](ItemsApi.md#v1itemsiddelete) | **DELETE** /v1/items/{id} | Delete Item
[**v1ItemsIdDuplicatePost**](ItemsApi.md#v1itemsidduplicatepost) | **POST** /v1/items/{id}/duplicate | Duplicate Item
[**v1ItemsIdGet**](ItemsApi.md#v1itemsidget) | **GET** /v1/items/{id} | Get Item
[**v1ItemsIdPatch**](ItemsApi.md#v1itemsidpatch) | **PATCH** /v1/items/{id} | Update Item
[**v1ItemsIdPathGet**](ItemsApi.md#v1itemsidpathget) | **GET** /v1/items/{id}/path | Get the full path of an item
[**v1ItemsIdPut**](ItemsApi.md#v1itemsidput) | **PUT** /v1/items/{id} | Update Item
[**v1ItemsIdQrcodeGet**](ItemsApi.md#v1itemsidqrcodeget) | **GET** /v1/items/{id}/qrcode | Get QR Code for Item
[**v1ItemsImportPost**](ItemsApi.md#v1itemsimportpost) | **POST** /v1/items/import | Import Items
[**v1ItemsPost**](ItemsApi.md#v1itemspost) | **POST** /v1/items | Create Item
[**v1LabelmakerAssetsIdGet**](ItemsApi.md#v1labelmakerassetsidget) | **GET** /v1/labelmaker/assets/{id} | Get Asset label
[**v1LabelmakerItemIdGet**](ItemsApi.md#v1labelmakeritemidget) | **GET** /v1/labelmaker/item/{id} | Get Item label
[**v1ProductsSearchFromBarcodeGet**](ItemsApi.md#v1productssearchfrombarcodeget) | **GET** /v1/products/search-from-barcode | Search EAN from Barcode
[**v1QrcodeGet**](ItemsApi.md#v1qrcodeget) | **GET** /v1/qrcode | Create QR Code


# **v1AssetsIdGet**
> RepoPaginationResultRepoItemSummary v1AssetsIdGet(id)

Get Item by Asset ID

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Asset ID

try {
    final result = api_instance.v1AssetsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1AssetsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Asset ID | 

### Return type

[**RepoPaginationResultRepoItemSummary**](RepoPaginationResultRepoItemSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsBulkEditPost**
> V1ItemBulkEditResult v1ItemsBulkEditPost(v1ItemBulkEditRequest)

Bulk Edit Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final v1ItemBulkEditRequest = V1ItemBulkEditRequest(); // V1ItemBulkEditRequest | Bulk Edit Data

try {
    final result = api_instance.v1ItemsBulkEditPost(v1ItemBulkEditRequest);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsBulkEditPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1ItemBulkEditRequest** | [**V1ItemBulkEditRequest**](V1ItemBulkEditRequest.md)| Bulk Edit Data | 

### Return type

[**V1ItemBulkEditResult**](V1ItemBulkEditResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsExportGet**
> String v1ItemsExportGet()

Export Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();

try {
    final result = api_instance.v1ItemsExportGet();
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsExportGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsFieldsGet**
> List<String> v1ItemsFieldsGet()

Get All Custom Field Names

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();

try {
    final result = api_instance.v1ItemsFieldsGet();
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsFieldsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**List<String>**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsFieldsValuesGet**
> List<String> v1ItemsFieldsValuesGet()

Get All Custom Field Values

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();

try {
    final result = api_instance.v1ItemsFieldsValuesGet();
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsFieldsValuesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**List<String>**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsGet**
> RepoPaginationResultRepoItemSummary v1ItemsGet(q, page, pageSize, tags, locations, parentIds)

Query All Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final q = q_example; // String | search string
final page = 56; // int | page number
final pageSize = 56; // int | items per page
final tags = []; // List<String> | tags Ids
final locations = []; // List<String> | location Ids
final parentIds = []; // List<String> | parent Ids

try {
    final result = api_instance.v1ItemsGet(q, page, pageSize, tags, locations, parentIds);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**| search string | [optional] 
 **page** | **int**| page number | [optional] 
 **pageSize** | **int**| items per page | [optional] 
 **tags** | [**List<String>**](String.md)| tags Ids | [optional] [default to const []]
 **locations** | [**List<String>**](String.md)| location Ids | [optional] [default to const []]
 **parentIds** | [**List<String>**](String.md)| parent Ids | [optional] [default to const []]

### Return type

[**RepoPaginationResultRepoItemSummary**](RepoPaginationResultRepoItemSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdActivityGet**
> RepoPaginationResultRepoActivityLogOut v1ItemsIdActivityGet(id, eventType, page, pageSize)

Get Item Activity Log

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID
final eventType = eventType_example; // String | Filter by event type (e.g. move, field_change, condition_change, created)
final page = 56; // int | Page number (default 1)
final pageSize = 56; // int | Page size (default 25)

try {
    final result = api_instance.v1ItemsIdActivityGet(id, eventType, page, pageSize);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsIdActivityGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **eventType** | **String**| Filter by event type (e.g. move, field_change, condition_change, created) | [optional] 
 **page** | **int**| Page number (default 1) | [optional] 
 **pageSize** | **int**| Page size (default 25) | [optional] 

### Return type

[**RepoPaginationResultRepoActivityLogOut**](RepoPaginationResultRepoActivityLogOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdDelete**
> v1ItemsIdDelete(id)

Delete Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID

try {
    api_instance.v1ItemsIdDelete(id);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdDuplicatePost**
> RepoItemOut v1ItemsIdDuplicatePost(id, repoDuplicateOptions)

Duplicate Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID
final repoDuplicateOptions = RepoDuplicateOptions(); // RepoDuplicateOptions | Duplicate Options

try {
    final result = api_instance.v1ItemsIdDuplicatePost(id, repoDuplicateOptions);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsIdDuplicatePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **repoDuplicateOptions** | [**RepoDuplicateOptions**](RepoDuplicateOptions.md)| Duplicate Options | 

### Return type

[**RepoItemOut**](RepoItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdGet**
> RepoItemOut v1ItemsIdGet(id)

Get Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID

try {
    final result = api_instance.v1ItemsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 

### Return type

[**RepoItemOut**](RepoItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdPatch**
> RepoItemOut v1ItemsIdPatch(id, repoItemPatch)

Update Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID
final repoItemPatch = RepoItemPatch(); // RepoItemPatch | Item Data

try {
    final result = api_instance.v1ItemsIdPatch(id, repoItemPatch);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **repoItemPatch** | [**RepoItemPatch**](RepoItemPatch.md)| Item Data | 

### Return type

[**RepoItemOut**](RepoItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdPathGet**
> List<RepoItemPath> v1ItemsIdPathGet(id)

Get the full path of an item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID

try {
    final result = api_instance.v1ItemsIdPathGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsIdPathGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 

### Return type

[**List<RepoItemPath>**](RepoItemPath.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdPut**
> RepoItemOut v1ItemsIdPut(id, repoItemUpdate)

Update Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID
final repoItemUpdate = RepoItemUpdate(); // RepoItemUpdate | Item Data

try {
    final result = api_instance.v1ItemsIdPut(id, repoItemUpdate);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **repoItemUpdate** | [**RepoItemUpdate**](RepoItemUpdate.md)| Item Data | 

### Return type

[**RepoItemOut**](RepoItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdQrcodeGet**
> String v1ItemsIdQrcodeGet(id)

Get QR Code for Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID

try {
    final result = api_instance.v1ItemsIdQrcodeGet(id);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsIdQrcodeGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 

### Return type

**String**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: image/jpeg

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsImportPost**
> v1ItemsImportPost(csv)

Import Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final csv = BINARY_DATA_HERE; // MultipartFile | Image to upload

try {
    api_instance.v1ItemsImportPost(csv);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsImportPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **csv** | **MultipartFile**| Image to upload | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsPost**
> RepoItemSummary v1ItemsPost(repoItemCreate)

Create Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final repoItemCreate = RepoItemCreate(); // RepoItemCreate | Item Data

try {
    final result = api_instance.v1ItemsPost(repoItemCreate);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ItemsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoItemCreate** | [**RepoItemCreate**](RepoItemCreate.md)| Item Data | 

### Return type

[**RepoItemSummary**](RepoItemSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LabelmakerAssetsIdGet**
> String v1LabelmakerAssetsIdGet(id, print)

Get Asset label

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Asset ID
final print = true; // bool | Print this label, defaults to false

try {
    final result = api_instance.v1LabelmakerAssetsIdGet(id, print);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1LabelmakerAssetsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Asset ID | 
 **print** | **bool**| Print this label, defaults to false | [optional] 

### Return type

**String**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LabelmakerItemIdGet**
> String v1LabelmakerItemIdGet(id, print)

Get Item label

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final id = id_example; // String | Item ID
final print = true; // bool | Print this label, defaults to false

try {
    final result = api_instance.v1LabelmakerItemIdGet(id, print);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1LabelmakerItemIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **print** | **bool**| Print this label, defaults to false | [optional] 

### Return type

**String**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ProductsSearchFromBarcodeGet**
> List<RepoBarcodeProduct> v1ProductsSearchFromBarcodeGet(data)

Search EAN from Barcode

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final data = data_example; // String | barcode to be searched

try {
    final result = api_instance.v1ProductsSearchFromBarcodeGet(data);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1ProductsSearchFromBarcodeGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **data** | **String**| barcode to be searched | [optional] 

### Return type

[**List<RepoBarcodeProduct>**](RepoBarcodeProduct.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1QrcodeGet**
> String v1QrcodeGet(data)

Create QR Code

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsApi();
final data = data_example; // String | data to be encoded into qrcode

try {
    final result = api_instance.v1QrcodeGet(data);
    print(result);
} catch (e) {
    print('Exception when calling ItemsApi->v1QrcodeGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **data** | **String**| data to be encoded into qrcode | [optional] 

### Return type

**String**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

