# hoomi_api.api.MaintenanceApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1MaintenanceGet**](MaintenanceApi.md#v1maintenanceget) | **GET** /v1/maintenance | Query All Maintenance
[**v1MaintenanceIdDelete**](MaintenanceApi.md#v1maintenanceiddelete) | **DELETE** /v1/maintenance/{id} | Delete Maintenance Entry
[**v1MaintenanceIdPut**](MaintenanceApi.md#v1maintenanceidput) | **PUT** /v1/maintenance/{id} | Update Maintenance Entry


# **v1MaintenanceGet**
> List<RepoMaintenanceEntryWithDetails> v1MaintenanceGet(status)

Query All Maintenance

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = MaintenanceApi();
final status = status_example; // String | 

try {
    final result = api_instance.v1MaintenanceGet(status);
    print(result);
} catch (e) {
    print('Exception when calling MaintenanceApi->v1MaintenanceGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | **String**|  | [optional] 

### Return type

[**List<RepoMaintenanceEntryWithDetails>**](RepoMaintenanceEntryWithDetails.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1MaintenanceIdDelete**
> v1MaintenanceIdDelete(id)

Delete Maintenance Entry

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = MaintenanceApi();
final id = id_example; // String | Maintenance ID

try {
    api_instance.v1MaintenanceIdDelete(id);
} catch (e) {
    print('Exception when calling MaintenanceApi->v1MaintenanceIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Maintenance ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1MaintenanceIdPut**
> RepoMaintenanceEntry v1MaintenanceIdPut(id, repoMaintenanceEntryUpdate)

Update Maintenance Entry

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = MaintenanceApi();
final id = id_example; // String | Maintenance ID
final repoMaintenanceEntryUpdate = RepoMaintenanceEntryUpdate(); // RepoMaintenanceEntryUpdate | Entry Data

try {
    final result = api_instance.v1MaintenanceIdPut(id, repoMaintenanceEntryUpdate);
    print(result);
} catch (e) {
    print('Exception when calling MaintenanceApi->v1MaintenanceIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Maintenance ID | 
 **repoMaintenanceEntryUpdate** | [**RepoMaintenanceEntryUpdate**](RepoMaintenanceEntryUpdate.md)| Entry Data | 

### Return type

[**RepoMaintenanceEntry**](RepoMaintenanceEntry.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

