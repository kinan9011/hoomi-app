# hoomi_api.api.LendingApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ItemsIdLendingGet**](LendingApi.md#v1itemsidlendingget) | **GET** /v1/items/{id}/lending | Get Lending History for Item
[**v1ItemsIdLendingPost**](LendingApi.md#v1itemsidlendingpost) | **POST** /v1/items/{id}/lending | Create Lending Record
[**v1LendingActiveCountGet**](LendingApi.md#v1lendingactivecountget) | **GET** /v1/lending/active-count | Get Active (unreturned) Lending Records for Group
[**v1LendingIdDelete**](LendingApi.md#v1lendingiddelete) | **DELETE** /v1/lending/{id} | Delete Lending Record
[**v1LendingIdReturnPatch**](LendingApi.md#v1lendingidreturnpatch) | **PATCH** /v1/lending/{id}/return | Mark Lending Record as Returned


# **v1ItemsIdLendingGet**
> List<RepoLendingRecordOut> v1ItemsIdLendingGet(id)

Get Lending History for Item

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LendingApi();
final id = id_example; // String | Item ID

try {
    final result = api_instance.v1ItemsIdLendingGet(id);
    print(result);
} catch (e) {
    print('Exception when calling LendingApi->v1ItemsIdLendingGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 

### Return type

[**List<RepoLendingRecordOut>**](RepoLendingRecordOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdLendingPost**
> RepoLendingRecordOut v1ItemsIdLendingPost(id, repoLendingRecordCreate)

Create Lending Record

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LendingApi();
final id = id_example; // String | Item ID
final repoLendingRecordCreate = RepoLendingRecordCreate(); // RepoLendingRecordCreate | Lending Record

try {
    final result = api_instance.v1ItemsIdLendingPost(id, repoLendingRecordCreate);
    print(result);
} catch (e) {
    print('Exception when calling LendingApi->v1ItemsIdLendingPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **repoLendingRecordCreate** | [**RepoLendingRecordCreate**](RepoLendingRecordCreate.md)| Lending Record | 

### Return type

[**RepoLendingRecordOut**](RepoLendingRecordOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LendingActiveCountGet**
> V1ActiveLendingResponse v1LendingActiveCountGet()

Get Active (unreturned) Lending Records for Group

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LendingApi();

try {
    final result = api_instance.v1LendingActiveCountGet();
    print(result);
} catch (e) {
    print('Exception when calling LendingApi->v1LendingActiveCountGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ActiveLendingResponse**](V1ActiveLendingResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LendingIdDelete**
> v1LendingIdDelete(id)

Delete Lending Record

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LendingApi();
final id = id_example; // String | Lending Record ID

try {
    api_instance.v1LendingIdDelete(id);
} catch (e) {
    print('Exception when calling LendingApi->v1LendingIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Lending Record ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1LendingIdReturnPatch**
> RepoLendingRecordOut v1LendingIdReturnPatch(id, repoLendingReturnBody)

Mark Lending Record as Returned

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = LendingApi();
final id = id_example; // String | Lending Record ID
final repoLendingReturnBody = RepoLendingReturnBody(); // RepoLendingReturnBody | Return details

try {
    final result = api_instance.v1LendingIdReturnPatch(id, repoLendingReturnBody);
    print(result);
} catch (e) {
    print('Exception when calling LendingApi->v1LendingIdReturnPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Lending Record ID | 
 **repoLendingReturnBody** | [**RepoLendingReturnBody**](RepoLendingReturnBody.md)| Return details | [optional] 

### Return type

[**RepoLendingRecordOut**](RepoLendingRecordOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

