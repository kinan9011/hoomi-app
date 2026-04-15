# hoomi_api.api.StatisticsApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1GroupsStatisticsGet**](StatisticsApi.md#v1groupsstatisticsget) | **GET** /v1/groups/statistics | Get Group Statistics
[**v1GroupsStatisticsLocationsGet**](StatisticsApi.md#v1groupsstatisticslocationsget) | **GET** /v1/groups/statistics/locations | Get Location Statistics
[**v1GroupsStatisticsMaintenanceCostsGet**](StatisticsApi.md#v1groupsstatisticsmaintenancecostsget) | **GET** /v1/groups/statistics/maintenance-costs | Get Maintenance Costs by Month
[**v1GroupsStatisticsMostExpensiveGet**](StatisticsApi.md#v1groupsstatisticsmostexpensiveget) | **GET** /v1/groups/statistics/most-expensive | Get Most Expensive Items
[**v1GroupsStatisticsPurchasePriceGet**](StatisticsApi.md#v1groupsstatisticspurchasepriceget) | **GET** /v1/groups/statistics/purchase-price | Get Purchase Price Statistics
[**v1GroupsStatisticsTagsGet**](StatisticsApi.md#v1groupsstatisticstagsget) | **GET** /v1/groups/statistics/tags | Get Tags Statistics
[**v1GroupsStatisticsWarrantyExpiringGet**](StatisticsApi.md#v1groupsstatisticswarrantyexpiringget) | **GET** /v1/groups/statistics/warranty-expiring | Get Warranty Expiring Items


# **v1GroupsStatisticsGet**
> RepoGroupStatistics v1GroupsStatisticsGet()

Get Group Statistics

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = StatisticsApi();

try {
    final result = api_instance.v1GroupsStatisticsGet();
    print(result);
} catch (e) {
    print('Exception when calling StatisticsApi->v1GroupsStatisticsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RepoGroupStatistics**](RepoGroupStatistics.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsStatisticsLocationsGet**
> List<RepoTotalsByOrganizer> v1GroupsStatisticsLocationsGet()

Get Location Statistics

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = StatisticsApi();

try {
    final result = api_instance.v1GroupsStatisticsLocationsGet();
    print(result);
} catch (e) {
    print('Exception when calling StatisticsApi->v1GroupsStatisticsLocationsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoTotalsByOrganizer>**](RepoTotalsByOrganizer.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsStatisticsMaintenanceCostsGet**
> List<RepoMaintenanceCostByPeriod> v1GroupsStatisticsMaintenanceCostsGet(months)

Get Maintenance Costs by Month

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = StatisticsApi();
final months = 56; // int | months back (default 12)

try {
    final result = api_instance.v1GroupsStatisticsMaintenanceCostsGet(months);
    print(result);
} catch (e) {
    print('Exception when calling StatisticsApi->v1GroupsStatisticsMaintenanceCostsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **months** | **int**| months back (default 12) | [optional] 

### Return type

[**List<RepoMaintenanceCostByPeriod>**](RepoMaintenanceCostByPeriod.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsStatisticsMostExpensiveGet**
> List<RepoItemSummary> v1GroupsStatisticsMostExpensiveGet(limit)

Get Most Expensive Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = StatisticsApi();
final limit = 56; // int | limit (default 10, max 50)

try {
    final result = api_instance.v1GroupsStatisticsMostExpensiveGet(limit);
    print(result);
} catch (e) {
    print('Exception when calling StatisticsApi->v1GroupsStatisticsMostExpensiveGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| limit (default 10, max 50) | [optional] 

### Return type

[**List<RepoItemSummary>**](RepoItemSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsStatisticsPurchasePriceGet**
> RepoValueOverTime v1GroupsStatisticsPurchasePriceGet(start, end)

Get Purchase Price Statistics

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = StatisticsApi();
final start = start_example; // String | start date
final end = end_example; // String | end date

try {
    final result = api_instance.v1GroupsStatisticsPurchasePriceGet(start, end);
    print(result);
} catch (e) {
    print('Exception when calling StatisticsApi->v1GroupsStatisticsPurchasePriceGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **start** | **String**| start date | [optional] 
 **end** | **String**| end date | [optional] 

### Return type

[**RepoValueOverTime**](RepoValueOverTime.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsStatisticsTagsGet**
> List<RepoTotalsByOrganizer> v1GroupsStatisticsTagsGet()

Get Tags Statistics

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = StatisticsApi();

try {
    final result = api_instance.v1GroupsStatisticsTagsGet();
    print(result);
} catch (e) {
    print('Exception when calling StatisticsApi->v1GroupsStatisticsTagsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoTotalsByOrganizer>**](RepoTotalsByOrganizer.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsStatisticsWarrantyExpiringGet**
> List<RepoItemSummary> v1GroupsStatisticsWarrantyExpiringGet(days)

Get Warranty Expiring Items

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = StatisticsApi();
final days = 56; // int | days ahead (default 30)

try {
    final result = api_instance.v1GroupsStatisticsWarrantyExpiringGet(days);
    print(result);
} catch (e) {
    print('Exception when calling StatisticsApi->v1GroupsStatisticsWarrantyExpiringGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **days** | **int**| days ahead (default 30) | [optional] 

### Return type

[**List<RepoItemSummary>**](RepoItemSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

