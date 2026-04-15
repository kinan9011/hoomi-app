# hoomi_api.api.FloorPlansApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1LocationsIdFloorPlanDelete**](FloorPlansApi.md#v1locationsidfloorplandelete) | **DELETE** /v1/locations/{id}/floor-plan | Delete Floor Plan for Location
[**v1LocationsIdFloorPlanGet**](FloorPlansApi.md#v1locationsidfloorplanget) | **GET** /v1/locations/{id}/floor-plan | Get Floor Plan for Location
[**v1LocationsIdFloorPlanImageGet**](FloorPlansApi.md#v1locationsidfloorplanimageget) | **GET** /v1/locations/{id}/floor-plan/image | Serve Floor Plan Image
[**v1LocationsIdFloorPlanMarkersPut**](FloorPlansApi.md#v1locationsidfloorplanmarkersput) | **PUT** /v1/locations/{id}/floor-plan/markers | Update Floor Plan Markers
[**v1LocationsIdFloorPlanPost**](FloorPlansApi.md#v1locationsidfloorplanpost) | **POST** /v1/locations/{id}/floor-plan | Create or replace Floor Plan for Location


# **v1LocationsIdFloorPlanDelete**
> v1LocationsIdFloorPlanDelete(id)

Delete Floor Plan for Location

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FloorPlansApi();
final id = id_example; // String | Location ID

try {
    api_instance.v1LocationsIdFloorPlanDelete(id);
} catch (e) {
    print('Exception when calling FloorPlansApi->v1LocationsIdFloorPlanDelete: $e\n');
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
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsIdFloorPlanGet**
> RepoFloorPlanOut v1LocationsIdFloorPlanGet(id)

Get Floor Plan for Location

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FloorPlansApi();
final id = id_example; // String | Location ID

try {
    final result = api_instance.v1LocationsIdFloorPlanGet(id);
    print(result);
} catch (e) {
    print('Exception when calling FloorPlansApi->v1LocationsIdFloorPlanGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Location ID | 

### Return type

[**RepoFloorPlanOut**](RepoFloorPlanOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsIdFloorPlanImageGet**
> v1LocationsIdFloorPlanImageGet(id)

Serve Floor Plan Image

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FloorPlansApi();
final id = id_example; // String | Location ID

try {
    api_instance.v1LocationsIdFloorPlanImageGet(id);
} catch (e) {
    print('Exception when calling FloorPlansApi->v1LocationsIdFloorPlanImageGet: $e\n');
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
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsIdFloorPlanMarkersPut**
> v1LocationsIdFloorPlanMarkersPut(id, body)

Update Floor Plan Markers

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FloorPlansApi();
final id = id_example; // String | Location ID
final body = Object(); // Object | Markers JSON array

try {
    api_instance.v1LocationsIdFloorPlanMarkersPut(id, body);
} catch (e) {
    print('Exception when calling FloorPlansApi->v1LocationsIdFloorPlanMarkersPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Location ID | 
 **body** | **Object**| Markers JSON array | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LocationsIdFloorPlanPost**
> RepoFloorPlanOut v1LocationsIdFloorPlanPost(id, file)

Create or replace Floor Plan for Location

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = FloorPlansApi();
final id = id_example; // String | Location ID
final file = BINARY_DATA_HERE; // MultipartFile | Floor plan image

try {
    final result = api_instance.v1LocationsIdFloorPlanPost(id, file);
    print(result);
} catch (e) {
    print('Exception when calling FloorPlansApi->v1LocationsIdFloorPlanPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Location ID | 
 **file** | **MultipartFile**| Floor plan image | 

### Return type

[**RepoFloorPlanOut**](RepoFloorPlanOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

