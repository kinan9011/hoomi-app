# hoomi_api.api.ReportingApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ReportingBillOfMaterialsGet**](ReportingApi.md#v1reportingbillofmaterialsget) | **GET** /v1/reporting/bill-of-materials | Export Bill of Materials
[**v1ReportingInsuranceGet**](ReportingApi.md#v1reportinginsuranceget) | **GET** /v1/reporting/insurance | Generate Insurance Report PDF


# **v1ReportingBillOfMaterialsGet**
> String v1ReportingBillOfMaterialsGet()

Export Bill of Materials

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ReportingApi();

try {
    final result = api_instance.v1ReportingBillOfMaterialsGet();
    print(result);
} catch (e) {
    print('Exception when calling ReportingApi->v1ReportingBillOfMaterialsGet: $e\n');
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
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ReportingInsuranceGet**
> String v1ReportingInsuranceGet(locationId, tagId, insuredOnly)

Generate Insurance Report PDF

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ReportingApi();
final locationId = locationId_example; // String | Comma-separated location UUIDs to filter by
final tagId = tagId_example; // String | Comma-separated tag UUIDs to filter by
final insuredOnly = true; // bool | If true, only include insured items

try {
    final result = api_instance.v1ReportingInsuranceGet(locationId, tagId, insuredOnly);
    print(result);
} catch (e) {
    print('Exception when calling ReportingApi->v1ReportingInsuranceGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **locationId** | **String**| Comma-separated location UUIDs to filter by | [optional] 
 **tagId** | **String**| Comma-separated tag UUIDs to filter by | [optional] 
 **insuredOnly** | **bool**| If true, only include insured items | [optional] 

### Return type

**String**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/pdf

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

