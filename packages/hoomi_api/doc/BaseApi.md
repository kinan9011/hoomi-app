# hoomi_api.api.BaseApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1CurrencyGet**](BaseApi.md#v1currencyget) | **GET** /v1/currency | Currency
[**v1StatusGet**](BaseApi.md#v1statusget) | **GET** /v1/status | Application Info


# **v1CurrencyGet**
> CurrenciesCurrency v1CurrencyGet()

Currency

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = BaseApi();

try {
    final result = api_instance.v1CurrencyGet();
    print(result);
} catch (e) {
    print('Exception when calling BaseApi->v1CurrencyGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CurrenciesCurrency**](CurrenciesCurrency.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1StatusGet**
> V1APISummary v1StatusGet()

Application Info

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = BaseApi();

try {
    final result = api_instance.v1StatusGet();
    print(result);
} catch (e) {
    print('Exception when calling BaseApi->v1StatusGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1APISummary**](V1APISummary.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

