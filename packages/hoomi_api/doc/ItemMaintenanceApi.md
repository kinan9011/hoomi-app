# hoomi_api.api.ItemMaintenanceApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ItemsIdMaintenanceGet**](ItemMaintenanceApi.md#v1itemsidmaintenanceget) | **GET** /v1/items/{id}/maintenance | Get Maintenance Log
[**v1ItemsIdMaintenancePost**](ItemMaintenanceApi.md#v1itemsidmaintenancepost) | **POST** /v1/items/{id}/maintenance | Create Maintenance Entry


# **v1ItemsIdMaintenanceGet**
> List<RepoMaintenanceEntryWithDetails> v1ItemsIdMaintenanceGet(id, status)

Get Maintenance Log

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemMaintenanceApi();
final id = id_example; // String | Item ID
final status = status_example; // String | 

try {
    final result = api_instance.v1ItemsIdMaintenanceGet(id, status);
    print(result);
} catch (e) {
    print('Exception when calling ItemMaintenanceApi->v1ItemsIdMaintenanceGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **status** | **String**|  | [optional] 

### Return type

[**List<RepoMaintenanceEntryWithDetails>**](RepoMaintenanceEntryWithDetails.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdMaintenancePost**
> RepoMaintenanceEntry v1ItemsIdMaintenancePost(id, repoMaintenanceEntryCreate)

Create Maintenance Entry

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemMaintenanceApi();
final id = id_example; // String | Item ID
final repoMaintenanceEntryCreate = RepoMaintenanceEntryCreate(); // RepoMaintenanceEntryCreate | Entry Data

try {
    final result = api_instance.v1ItemsIdMaintenancePost(id, repoMaintenanceEntryCreate);
    print(result);
} catch (e) {
    print('Exception when calling ItemMaintenanceApi->v1ItemsIdMaintenancePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **repoMaintenanceEntryCreate** | [**RepoMaintenanceEntryCreate**](RepoMaintenanceEntryCreate.md)| Entry Data | 

### Return type

[**RepoMaintenanceEntry**](RepoMaintenanceEntry.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

