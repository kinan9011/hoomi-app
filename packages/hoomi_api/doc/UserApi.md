# hoomi_api.api.UserApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1UsersChangePasswordPut**](UserApi.md#v1userschangepasswordput) | **PUT** /v1/users/change-password | Change Password
[**v1UsersRegisterPost**](UserApi.md#v1usersregisterpost) | **POST** /v1/users/register | Register New User
[**v1UsersSelfAuthLinksGet**](UserApi.md#v1usersselfauthlinksget) | **GET** /v1/users/self/auth-links | Get Linked Auth Accounts
[**v1UsersSelfAuthLinksIdDelete**](UserApi.md#v1usersselfauthlinksiddelete) | **DELETE** /v1/users/self/auth-links/{id} | Unlink Auth Account
[**v1UsersSelfAuthLinksSlugPost**](UserApi.md#v1usersselfauthlinksslugpost) | **POST** /v1/users/self/auth-links/{slug} | Initiate OAuth Account Linking
[**v1UsersSelfDelete**](UserApi.md#v1usersselfdelete) | **DELETE** /v1/users/self | Delete Account
[**v1UsersSelfGet**](UserApi.md#v1usersselfget) | **GET** /v1/users/self | Get User Self
[**v1UsersSelfPut**](UserApi.md#v1usersselfput) | **PUT** /v1/users/self | Update Account


# **v1UsersChangePasswordPut**
> v1UsersChangePasswordPut(v1ChangePassword)

Change Password

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = UserApi();
final v1ChangePassword = V1ChangePassword(); // V1ChangePassword | Password Payload

try {
    api_instance.v1UsersChangePasswordPut(v1ChangePassword);
} catch (e) {
    print('Exception when calling UserApi->v1UsersChangePasswordPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1ChangePassword** | [**V1ChangePassword**](V1ChangePassword.md)| Password Payload | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersRegisterPost**
> v1UsersRegisterPost(servicesUserRegistration)

Register New User

### Example
```dart
import 'package:hoomi_api/api.dart';

final api_instance = UserApi();
final servicesUserRegistration = ServicesUserRegistration(); // ServicesUserRegistration | User Data

try {
    api_instance.v1UsersRegisterPost(servicesUserRegistration);
} catch (e) {
    print('Exception when calling UserApi->v1UsersRegisterPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **servicesUserRegistration** | [**ServicesUserRegistration**](ServicesUserRegistration.md)| User Data | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfAuthLinksGet**
> V1ResultsRepoAuthLinkOut v1UsersSelfAuthLinksGet()

Get Linked Auth Accounts

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = UserApi();

try {
    final result = api_instance.v1UsersSelfAuthLinksGet();
    print(result);
} catch (e) {
    print('Exception when calling UserApi->v1UsersSelfAuthLinksGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ResultsRepoAuthLinkOut**](V1ResultsRepoAuthLinkOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfAuthLinksIdDelete**
> v1UsersSelfAuthLinksIdDelete(id)

Unlink Auth Account

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = UserApi();
final id = id_example; // String | Auth Link ID

try {
    api_instance.v1UsersSelfAuthLinksIdDelete(id);
} catch (e) {
    print('Exception when calling UserApi->v1UsersSelfAuthLinksIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Auth Link ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfAuthLinksSlugPost**
> v1UsersSelfAuthLinksSlugPost(slug)

Initiate OAuth Account Linking

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = UserApi();
final slug = slug_example; // String | Provider Slug

try {
    api_instance.v1UsersSelfAuthLinksSlugPost(slug);
} catch (e) {
    print('Exception when calling UserApi->v1UsersSelfAuthLinksSlugPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **slug** | **String**| Provider Slug | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfDelete**
> v1UsersSelfDelete()

Delete Account

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = UserApi();

try {
    api_instance.v1UsersSelfDelete();
} catch (e) {
    print('Exception when calling UserApi->v1UsersSelfDelete: $e\n');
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

# **v1UsersSelfGet**
> V1UsersSelfGet200Response v1UsersSelfGet()

Get User Self

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = UserApi();

try {
    final result = api_instance.v1UsersSelfGet();
    print(result);
} catch (e) {
    print('Exception when calling UserApi->v1UsersSelfGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1UsersSelfGet200Response**](V1UsersSelfGet200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1UsersSelfPut**
> V1UsersSelfPut200Response v1UsersSelfPut(repoUserUpdate)

Update Account

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = UserApi();
final repoUserUpdate = RepoUserUpdate(); // RepoUserUpdate | User Data

try {
    final result = api_instance.v1UsersSelfPut(repoUserUpdate);
    print(result);
} catch (e) {
    print('Exception when calling UserApi->v1UsersSelfPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoUserUpdate** | [**RepoUserUpdate**](RepoUserUpdate.md)| User Data | 

### Return type

[**V1UsersSelfPut200Response**](V1UsersSelfPut200Response.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

