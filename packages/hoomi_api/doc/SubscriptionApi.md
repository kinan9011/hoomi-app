# hoomi_api.api.SubscriptionApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1SubscriptionCancelPost**](SubscriptionApi.md#v1subscriptioncancelpost) | **POST** /v1/subscription/cancel | Cancel Subscription
[**v1SubscriptionCheckoutPost**](SubscriptionApi.md#v1subscriptioncheckoutpost) | **POST** /v1/subscription/checkout | Create Subscription Checkout Session
[**v1SubscriptionPortalPost**](SubscriptionApi.md#v1subscriptionportalpost) | **POST** /v1/subscription/portal | Create Subscription Portal Session
[**v1SubscriptionSelfAssignPost**](SubscriptionApi.md#v1subscriptionselfassignpost) | **POST** /v1/subscription/self-assign | Self-Assign Free Tier
[**v1SubscriptionTiersGet**](SubscriptionApi.md#v1subscriptiontiersget) | **GET** /v1/subscription/tiers | Get Available Subscription Tiers
[**v1UsersSelfPaymentsGet**](SubscriptionApi.md#v1usersselfpaymentsget) | **GET** /v1/users/self/payments | Get User Payment History
[**v1UsersSelfSubscriptionGet**](SubscriptionApi.md#v1usersselfsubscriptionget) | **GET** /v1/users/self/subscription | Get User Subscription
[**v1UsersSelfUsageGet**](SubscriptionApi.md#v1usersselfusageget) | **GET** /v1/users/self/usage | Get User Usage Summary


# **v1SubscriptionCancelPost**
> v1SubscriptionCancelPost()

Cancel Subscription

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SubscriptionApi();

try {
    api_instance.v1SubscriptionCancelPost();
} catch (e) {
    print('Exception when calling SubscriptionApi->v1SubscriptionCancelPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SubscriptionCheckoutPost**
> v1SubscriptionCheckoutPost()

Create Subscription Checkout Session

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SubscriptionApi();

try {
    api_instance.v1SubscriptionCheckoutPost();
} catch (e) {
    print('Exception when calling SubscriptionApi->v1SubscriptionCheckoutPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SubscriptionPortalPost**
> v1SubscriptionPortalPost()

Create Subscription Portal Session

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SubscriptionApi();

try {
    api_instance.v1SubscriptionPortalPost();
} catch (e) {
    print('Exception when calling SubscriptionApi->v1SubscriptionPortalPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SubscriptionSelfAssignPost**
> v1SubscriptionSelfAssignPost()

Self-Assign Free Tier

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SubscriptionApi();

try {
    api_instance.v1SubscriptionSelfAssignPost();
} catch (e) {
    print('Exception when calling SubscriptionApi->v1SubscriptionSelfAssignPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1SubscriptionTiersGet**
> List<RepoSubscriptionTierOut> v1SubscriptionTiersGet()

Get Available Subscription Tiers

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SubscriptionApi();

try {
    final result = api_instance.v1SubscriptionTiersGet();
    print(result);
} catch (e) {
    print('Exception when calling SubscriptionApi->v1SubscriptionTiersGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoSubscriptionTierOut>**](RepoSubscriptionTierOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfPaymentsGet**
> List<RepoPaymentEventOut> v1UsersSelfPaymentsGet()

Get User Payment History

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SubscriptionApi();

try {
    final result = api_instance.v1UsersSelfPaymentsGet();
    print(result);
} catch (e) {
    print('Exception when calling SubscriptionApi->v1UsersSelfPaymentsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoPaymentEventOut>**](RepoPaymentEventOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfSubscriptionGet**
> ServicesSubscriptionContext v1UsersSelfSubscriptionGet()

Get User Subscription

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SubscriptionApi();

try {
    final result = api_instance.v1UsersSelfSubscriptionGet();
    print(result);
} catch (e) {
    print('Exception when calling SubscriptionApi->v1UsersSelfSubscriptionGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ServicesSubscriptionContext**](ServicesSubscriptionContext.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfUsageGet**
> ServicesUserUsageSummary v1UsersSelfUsageGet()

Get User Usage Summary

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = SubscriptionApi();

try {
    final result = api_instance.v1UsersSelfUsageGet();
    print(result);
} catch (e) {
    print('Exception when calling SubscriptionApi->v1UsersSelfUsageGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ServicesUserUsageSummary**](ServicesUserUsageSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

