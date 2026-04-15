# hoomi_api.api.Class2FAApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1UsersSelf2faRecoveryCodesRegeneratePost**](Class2FAApi.md#v1usersself2farecoverycodesregeneratepost) | **POST** /v1/users/self/2fa/recovery-codes/regenerate | Regenerate Recovery Codes
[**v1UsersSelf2faStatusGet**](Class2FAApi.md#v1usersself2fastatusget) | **GET** /v1/users/self/2fa/status | Get 2FA Status
[**v1UsersSelf2faVerifyPost**](Class2FAApi.md#v1usersself2faverifypost) | **POST** /v1/users/self/2fa/verify | Verify 2FA during login
[**v1UsersSelfTotpDelete**](Class2FAApi.md#v1usersselftotpdelete) | **DELETE** /v1/users/self/totp | Disable TOTP
[**v1UsersSelfTotpSetupPost**](Class2FAApi.md#v1usersselftotpsetuppost) | **POST** /v1/users/self/totp/setup | Setup TOTP
[**v1UsersSelfTotpVerifyPost**](Class2FAApi.md#v1usersselftotpverifypost) | **POST** /v1/users/self/totp/verify | Verify TOTP Setup
[**v1UsersSelfWebauthnIdDelete**](Class2FAApi.md#v1usersselfwebauthniddelete) | **DELETE** /v1/users/self/webauthn/{id} | Delete WebAuthn Credential
[**v1UsersSelfWebauthnRegisterBeginPost**](Class2FAApi.md#v1usersselfwebauthnregisterbeginpost) | **POST** /v1/users/self/webauthn/register/begin | Begin WebAuthn Registration
[**v1UsersSelfWebauthnRegisterFinishPost**](Class2FAApi.md#v1usersselfwebauthnregisterfinishpost) | **POST** /v1/users/self/webauthn/register/finish | Finish WebAuthn Registration


# **v1UsersSelf2faRecoveryCodesRegeneratePost**
> Map<String, Object> v1UsersSelf2faRecoveryCodesRegeneratePost()

Regenerate Recovery Codes

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();

try {
    final result = api_instance.v1UsersSelf2faRecoveryCodesRegeneratePost();
    print(result);
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelf2faRecoveryCodesRegeneratePost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**Map<String, Object>**](Object.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelf2faStatusGet**
> ServicesTwoFactorStatus v1UsersSelf2faStatusGet()

Get 2FA Status

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();

try {
    final result = api_instance.v1UsersSelf2faStatusGet();
    print(result);
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelf2faStatusGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ServicesTwoFactorStatus**](ServicesTwoFactorStatus.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelf2faVerifyPost**
> V1TokenResponse v1UsersSelf2faVerifyPost(body)

Verify 2FA during login

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();
final body = Object(); // Object | 2FA verification

try {
    final result = api_instance.v1UsersSelf2faVerifyPost(body);
    print(result);
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelf2faVerifyPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **Object**| 2FA verification | 

### Return type

[**V1TokenResponse**](V1TokenResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfTotpDelete**
> v1UsersSelfTotpDelete()

Disable TOTP

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();

try {
    api_instance.v1UsersSelfTotpDelete();
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelfTotpDelete: $e\n');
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

# **v1UsersSelfTotpSetupPost**
> ServicesTOTPSetupResult v1UsersSelfTotpSetupPost()

Setup TOTP

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();

try {
    final result = api_instance.v1UsersSelfTotpSetupPost();
    print(result);
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelfTotpSetupPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ServicesTOTPSetupResult**](ServicesTOTPSetupResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfTotpVerifyPost**
> Map<String, Object> v1UsersSelfTotpVerifyPost(body)

Verify TOTP Setup

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();
final body = Object(); // Object | TOTP code

try {
    final result = api_instance.v1UsersSelfTotpVerifyPost(body);
    print(result);
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelfTotpVerifyPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **Object**| TOTP code | 

### Return type

[**Map<String, Object>**](Object.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfWebauthnIdDelete**
> v1UsersSelfWebauthnIdDelete(id)

Delete WebAuthn Credential

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();
final id = id_example; // String | Credential ID

try {
    api_instance.v1UsersSelfWebauthnIdDelete(id);
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelfWebauthnIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Credential ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfWebauthnRegisterBeginPost**
> v1UsersSelfWebauthnRegisterBeginPost()

Begin WebAuthn Registration

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();

try {
    api_instance.v1UsersSelfWebauthnRegisterBeginPost();
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelfWebauthnRegisterBeginPost: $e\n');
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

# **v1UsersSelfWebauthnRegisterFinishPost**
> v1UsersSelfWebauthnRegisterFinishPost()

Finish WebAuthn Registration

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = Class2FAApi();

try {
    api_instance.v1UsersSelfWebauthnRegisterFinishPost();
} catch (e) {
    print('Exception when calling Class2FAApi->v1UsersSelfWebauthnRegisterFinishPost: $e\n');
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

