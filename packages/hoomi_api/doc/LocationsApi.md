# hoomi_api.api.LocationsApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1LabelmakerLocationIdGet**](LocationsApi.md#v1labelmakerlocationidget) | **GET** /v1/labelmaker/location/{id} | Get Location label
[**v1LocationsGet**](LocationsApi.md#v1locationsget) | **GET** /v1/locations | Get All Locations
[**v1LocationsIdDelete**](LocationsApi.md#v1locationsiddelete) | **DELETE** /v1/locations/{id} | Delete Location
[**v1LocationsIdGet**](LocationsApi.md#v1locationsidget) | **GET** /v1/locations/{id} | Get Location
[**v1LocationsIdPut**](LocationsApi.md#v1locationsidput) | **PUT** /v1/locations/{id} | Update Location
[**v1LocationsPost**](LocationsApi.md#v1locationspost) | **POST** /v1/locations | Create Location
[**v1LocationsTreeGet**](LocationsApi.md#v1locationstreeget) | **GET** /v1/locations/tree | Get Locations Tree


# **v1LabelmakerLocationIdGet**
> String v1LabelmakerLocationIdGet(id, print)

Get Location label

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LocationsApi();
final id = id_example; // String | Location ID
final print = true; // bool | Print this label, defaults to false

try {
    final result = api_instance.v1LabelmakerLocationIdGet(id, print);
    print(result);
} catch (e) {
    print('Exception when calling LocationsApi->v1LabelmakerLocationIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Location ID | 
 **print** | **bool**| Print this label, defaults to false | [optional] 

### Return type

**String**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsGet**
> List<RepoLocationOutCount> v1LocationsGet(filterChildren)

Get All Locations

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LocationsApi();
final filterChildren = true; // bool | Filter locations with parents

try {
    final result = api_instance.v1LocationsGet(filterChildren);
    print(result);
} catch (e) {
    print('Exception when calling LocationsApi->v1LocationsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **filterChildren** | **bool**| Filter locations with parents | [optional] 

### Return type

[**List<RepoLocationOutCount>**](RepoLocationOutCount.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsIdDelete**
> v1LocationsIdDelete(id)

Delete Location

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LocationsApi();
final id = id_example; // String | Location ID

try {
    api_instance.v1LocationsIdDelete(id);
} catch (e) {
    print('Exception when calling LocationsApi->v1LocationsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Location ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsIdGet**
> RepoLocationOut v1LocationsIdGet(id)

Get Location

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LocationsApi();
final id = id_example; // String | Location ID

try {
    final result = api_instance.v1LocationsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling LocationsApi->v1LocationsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Location ID | 

### Return type

[**RepoLocationOut**](RepoLocationOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsIdPut**
> RepoLocationOut v1LocationsIdPut(id, repoLocationUpdate)

Update Location

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LocationsApi();
final id = id_example; // String | Location ID
final repoLocationUpdate = RepoLocationUpdate(); // RepoLocationUpdate | Location Data

try {
    final result = api_instance.v1LocationsIdPut(id, repoLocationUpdate);
    print(result);
} catch (e) {
    print('Exception when calling LocationsApi->v1LocationsIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Location ID | 
 **repoLocationUpdate** | [**RepoLocationUpdate**](RepoLocationUpdate.md)| Location Data | 

### Return type

[**RepoLocationOut**](RepoLocationOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsPost**
> RepoLocationSummary v1LocationsPost(repoLocationCreate)

Create Location

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LocationsApi();
final repoLocationCreate = RepoLocationCreate(); // RepoLocationCreate | Location Data

try {
    final result = api_instance.v1LocationsPost(repoLocationCreate);
    print(result);
} catch (e) {
    print('Exception when calling LocationsApi->v1LocationsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoLocationCreate** | [**RepoLocationCreate**](RepoLocationCreate.md)| Location Data | 

### Return type

[**RepoLocationSummary**](RepoLocationSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsTreeGet**
> List<RepoTreeItem> v1LocationsTreeGet(withItems)

Get Locations Tree

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LocationsApi();
final withItems = true; // bool | include items in response tree

try {
    final result = api_instance.v1LocationsTreeGet(withItems);
    print(result);
} catch (e) {
    print('Exception when calling LocationsApi->v1LocationsTreeGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **withItems** | **bool**| include items in response tree | [optional] 

### Return type

[**List<RepoTreeItem>**](RepoTreeItem.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

