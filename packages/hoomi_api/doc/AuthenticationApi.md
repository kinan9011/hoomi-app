# hoomi_api.api.AuthenticationApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1UsersLoginOidcCallbackGet**](AuthenticationApi.md#v1usersloginoidccallbackget) | **GET** /v1/users/login/oidc/callback | OIDC Callback Handler
[**v1UsersLoginOidcGet**](AuthenticationApi.md#v1usersloginoidcget) | **GET** /v1/users/login/oidc | OIDC Login Initiation
[**v1UsersLoginPost**](AuthenticationApi.md#v1usersloginpost) | **POST** /v1/users/login | User Login
[**v1UsersLoginSlugCallbackGet**](AuthenticationApi.md#v1usersloginslugcallbackget) | **GET** /v1/users/login/{slug}/callback | Dynamic Provider Callback Handler
[**v1UsersLoginSlugGet**](AuthenticationApi.md#v1usersloginslugget) | **GET** /v1/users/login/{slug} | Dynamic Provider Login Initiation
[**v1UsersLogoutPost**](AuthenticationApi.md#v1userslogoutpost) | **POST** /v1/users/logout | User Logout
[**v1UsersRefreshGet**](AuthenticationApi.md#v1usersrefreshget) | **GET** /v1/users/refresh | User Token Refresh


# **v1UsersLoginOidcCallbackGet**
> v1UsersLoginOidcCallbackGet(code, state)

OIDC Callback Handler

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = AuthenticationApi();
final code = code_example; // String | Authorization code
final state = state_example; // String | State parameter

try {
    api_instance.v1UsersLoginOidcCallbackGet(code, state);
} catch (e) {
    print('Exception when calling AuthenticationApi->v1UsersLoginOidcCallbackGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **code** | **String**| Authorization code | 
 **state** | **String**| State parameter | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersLoginOidcGet**
> v1UsersLoginOidcGet()

OIDC Login Initiation

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = AuthenticationApi();

try {
    api_instance.v1UsersLoginOidcGet();
} catch (e) {
    print('Exception when calling AuthenticationApi->v1UsersLoginOidcGet: $e\n');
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

# **v1UsersLoginPost**
> V1TokenResponse v1UsersLoginPost(provider, password, stayLoggedIn, username)

User Login

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = AuthenticationApi();
final provider = provider_example; // String | auth provider
final password = password_example; // String | 
final stayLoggedIn = true; // bool | 
final username = username_example; // String | 

try {
    final result = api_instance.v1UsersLoginPost(provider, password, stayLoggedIn, username);
    print(result);
} catch (e) {
    print('Exception when calling AuthenticationApi->v1UsersLoginPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **provider** | **String**| auth provider | [optional] 
 **password** | **String**|  | [optional] 
 **stayLoggedIn** | **bool**|  | [optional] 
 **username** | **String**|  | [optional] 

### Return type

[**V1TokenResponse**](V1TokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/x-www-form-urlencoded, application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersLoginSlugCallbackGet**
> v1UsersLoginSlugCallbackGet(slug, code, state)

Dynamic Provider Callback Handler

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = AuthenticationApi();
final slug = slug_example; // String | Provider slug
final code = code_example; // String | Authorization code
final state = state_example; // String | State parameter

try {
    api_instance.v1UsersLoginSlugCallbackGet(slug, code, state);
} catch (e) {
    print('Exception when calling AuthenticationApi->v1UsersLoginSlugCallbackGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **slug** | **String**| Provider slug | 
 **code** | **String**| Authorization code | 
 **state** | **String**| State parameter | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersLoginSlugGet**
> v1UsersLoginSlugGet(slug)

Dynamic Provider Login Initiation

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = AuthenticationApi();
final slug = slug_example; // String | Provider slug

try {
    api_instance.v1UsersLoginSlugGet(slug);
} catch (e) {
    print('Exception when calling AuthenticationApi->v1UsersLoginSlugGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **slug** | **String**| Provider slug | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersLogoutPost**
> v1UsersLogoutPost()

User Logout

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AuthenticationApi();

try {
    api_instance.v1UsersLogoutPost();
} catch (e) {
    print('Exception when calling AuthenticationApi->v1UsersLogoutPost: $e\n');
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

# **v1UsersRefreshGet**
> v1UsersRefreshGet()

User Token Refresh

handleAuthRefresh returns a handler that will issue a new token from an existing token. This does not validate that the user still exists within the database.

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AuthenticationApi();

try {
    api_instance.v1UsersRefreshGet();
} catch (e) {
    print('Exception when calling AuthenticationApi->v1UsersRefreshGet: $e\n');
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

