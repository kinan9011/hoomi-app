# hoomi_api.api.PublicApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1LandingPageGet**](PublicApi.md#v1landingpageget) | **GET** /v1/landing-page | Get Landing Page Content
[**v1TiersGet**](PublicApi.md#v1tiersget) | **GET** /v1/tiers | Get Public Subscription Tiers


# **v1LandingPageGet**
> V1LandingPageContent v1LandingPageGet()

Get Landing Page Content

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = PublicApi();

try {
    final result = api_instance.v1LandingPageGet();
    print(result);
} catch (e) {
    print('Exception when calling PublicApi->v1LandingPageGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1LandingPageContent**](V1LandingPageContent.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1TiersGet**
> V1ResultsV1PublicTierOut v1TiersGet()

Get Public Subscription Tiers

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = PublicApi();

try {
    final result = api_instance.v1TiersGet();
    print(result);
} catch (e) {
    print('Exception when calling PublicApi->v1TiersGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ResultsV1PublicTierOut**](V1ResultsV1PublicTierOut.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

