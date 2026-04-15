# hoomi_api.api.WebhookApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1WebhooksStripePost**](WebhookApi.md#v1webhooksstripepost) | **POST** /v1/webhooks/stripe | Stripe Webhook


# **v1WebhooksStripePost**
> v1WebhooksStripePost()

Stripe Webhook

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = WebhookApi();

try {
    api_instance.v1WebhooksStripePost();
} catch (e) {
    print('Exception when calling WebhookApi->v1WebhooksStripePost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

