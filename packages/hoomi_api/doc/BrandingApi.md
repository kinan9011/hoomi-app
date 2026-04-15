# hoomi_api.api.BrandingApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1BrandingHelpLinksPut**](BrandingApi.md#v1brandinghelplinksput) | **PUT** /v1/branding/help-links | Update Help Links
[**v1BrandingLogoDelete**](BrandingApi.md#v1brandinglogodelete) | **DELETE** /v1/branding/logo | Delete Branding Logo
[**v1BrandingLogoGet**](BrandingApi.md#v1brandinglogoget) | **GET** /v1/branding/logo | Serve Branding Logo
[**v1BrandingLogoPost**](BrandingApi.md#v1brandinglogopost) | **POST** /v1/branding/logo | Upload Branding Logo
[**v1BrandingPut**](BrandingApi.md#v1brandingput) | **PUT** /v1/branding | Update Branding
[**v1BrandingSupportLinksPut**](BrandingApi.md#v1brandingsupportlinksput) | **PUT** /v1/branding/support-links | Update Support Links


# **v1BrandingHelpLinksPut**
> V1BrandingInfo v1BrandingHelpLinksPut(v1HelpLinksUpdateBody)

Update Help Links

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BrandingApi();
final v1HelpLinksUpdateBody = V1HelpLinksUpdateBody(); // V1HelpLinksUpdateBody | Help Links

try {
    final result = api_instance.v1BrandingHelpLinksPut(v1HelpLinksUpdateBody);
    print(result);
} catch (e) {
    print('Exception when calling BrandingApi->v1BrandingHelpLinksPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1HelpLinksUpdateBody** | [**V1HelpLinksUpdateBody**](V1HelpLinksUpdateBody.md)| Help Links | 

### Return type

[**V1BrandingInfo**](V1BrandingInfo.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BrandingLogoDelete**
> V1BrandingInfo v1BrandingLogoDelete()

Delete Branding Logo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BrandingApi();

try {
    final result = api_instance.v1BrandingLogoDelete();
    print(result);
} catch (e) {
    print('Exception when calling BrandingApi->v1BrandingLogoDelete: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1BrandingInfo**](V1BrandingInfo.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BrandingLogoGet**
> v1BrandingLogoGet()

Serve Branding Logo

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = BrandingApi();

try {
    api_instance.v1BrandingLogoGet();
} catch (e) {
    print('Exception when calling BrandingApi->v1BrandingLogoGet: $e\n');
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

# **v1BrandingLogoPost**
> V1BrandingInfo v1BrandingLogoPost(file)

Upload Branding Logo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BrandingApi();
final file = BINARY_DATA_HERE; // MultipartFile | Logo image file

try {
    final result = api_instance.v1BrandingLogoPost(file);
    print(result);
} catch (e) {
    print('Exception when calling BrandingApi->v1BrandingLogoPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **file** | **MultipartFile**| Logo image file | 

### Return type

[**V1BrandingInfo**](V1BrandingInfo.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BrandingPut**
> V1BrandingInfo v1BrandingPut(v1BrandingUpdateBody)

Update Branding

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BrandingApi();
final v1BrandingUpdateBody = V1BrandingUpdateBody(); // V1BrandingUpdateBody | Branding Update

try {
    final result = api_instance.v1BrandingPut(v1BrandingUpdateBody);
    print(result);
} catch (e) {
    print('Exception when calling BrandingApi->v1BrandingPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1BrandingUpdateBody** | [**V1BrandingUpdateBody**](V1BrandingUpdateBody.md)| Branding Update | 

### Return type

[**V1BrandingInfo**](V1BrandingInfo.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BrandingSupportLinksPut**
> V1BrandingInfo v1BrandingSupportLinksPut(v1SupportLinksUpdateBody)

Update Support Links

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BrandingApi();
final v1SupportLinksUpdateBody = V1SupportLinksUpdateBody(); // V1SupportLinksUpdateBody | Support Links

try {
    final result = api_instance.v1BrandingSupportLinksPut(v1SupportLinksUpdateBody);
    print(result);
} catch (e) {
    print('Exception when calling BrandingApi->v1BrandingSupportLinksPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1SupportLinksUpdateBody** | [**V1SupportLinksUpdateBody**](V1SupportLinksUpdateBody.md)| Support Links | 

### Return type

[**V1BrandingInfo**](V1BrandingInfo.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

