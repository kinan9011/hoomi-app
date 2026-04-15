# hoomi_api.api.AdminApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1AdminAuthProvidersGet**](AdminApi.md#v1adminauthprovidersget) | **GET** /v1/admin/auth/providers | Get All Auth Providers
[**v1AdminAuthProvidersPost**](AdminApi.md#v1adminauthproviderspost) | **POST** /v1/admin/auth/providers | Create Auth Provider
[**v1AdminAuthProvidersSlugDelete**](AdminApi.md#v1adminauthprovidersslugdelete) | **DELETE** /v1/admin/auth/providers/{slug} | Delete Auth Provider
[**v1AdminAuthProvidersSlugPut**](AdminApi.md#v1adminauthprovidersslugput) | **PUT** /v1/admin/auth/providers/{slug} | Update Auth Provider
[**v1AdminCollectionsCollectionIdDelete**](AdminApi.md#v1admincollectionscollectioniddelete) | **DELETE** /v1/admin/collections/{collection_id} | Delete Collection (Admin)
[**v1AdminCollectionsCollectionIdMembersGet**](AdminApi.md#v1admincollectionscollectionidmembersget) | **GET** /v1/admin/collections/{collection_id}/members | Get Collection Members (Admin)
[**v1AdminCollectionsCollectionIdMembersUserIdDelete**](AdminApi.md#v1admincollectionscollectionidmembersuseriddelete) | **DELETE** /v1/admin/collections/{collection_id}/members/{user_id} | Remove Collection Member (Admin)
[**v1AdminCollectionsCollectionIdMembersUserIdRolePut**](AdminApi.md#v1admincollectionscollectionidmembersuseridroleput) | **PUT** /v1/admin/collections/{collection_id}/members/{user_id}/role | Update Collection Member Role (Admin)
[**v1AdminCollectionsCollectionIdRolesGet**](AdminApi.md#v1admincollectionscollectionidrolesget) | **GET** /v1/admin/collections/{collection_id}/roles | Get Collection Roles (Admin)
[**v1AdminCollectionsGet**](AdminApi.md#v1admincollectionsget) | **GET** /v1/admin/collections | Get All Collections (Admin)
[**v1AdminLandingPagePut**](AdminApi.md#v1adminlandingpageput) | **PUT** /v1/admin/landing-page | Update Landing Page Content
[**v1AdminSettingsGet**](AdminApi.md#v1adminsettingsget) | **GET** /v1/admin/settings | Get Instance Settings
[**v1AdminSettingsPut**](AdminApi.md#v1adminsettingsput) | **PUT** /v1/admin/settings | Update Instance Settings
[**v1AdminSubscriptionBulkAssignPost**](AdminApi.md#v1adminsubscriptionbulkassignpost) | **POST** /v1/admin/subscription/bulk-assign | Bulk Assign Default Subscription Tier (Admin)
[**v1AdminSubscriptionPaymentsUserIdGet**](AdminApi.md#v1adminsubscriptionpaymentsuseridget) | **GET** /v1/admin/subscription/payments/{user_id} | Get User Payment History (Admin)
[**v1AdminSubscriptionTiersGet**](AdminApi.md#v1adminsubscriptiontiersget) | **GET** /v1/admin/subscription/tiers | Get All Subscription Tiers (Admin)
[**v1AdminSubscriptionTiersIdDelete**](AdminApi.md#v1adminsubscriptiontiersiddelete) | **DELETE** /v1/admin/subscription/tiers/{id} | Delete Subscription Tier (Admin)
[**v1AdminSubscriptionTiersIdPut**](AdminApi.md#v1adminsubscriptiontiersidput) | **PUT** /v1/admin/subscription/tiers/{id} | Update Subscription Tier (Admin)
[**v1AdminSubscriptionTiersPost**](AdminApi.md#v1adminsubscriptiontierspost) | **POST** /v1/admin/subscription/tiers | Create Subscription Tier (Admin)
[**v1AdminSubscriptionUsageUserIdGet**](AdminApi.md#v1adminsubscriptionusageuseridget) | **GET** /v1/admin/subscription/usage/{user_id} | Get User Usage Summary (Admin)
[**v1AdminSubscriptionUsersGet**](AdminApi.md#v1adminsubscriptionusersget) | **GET** /v1/admin/subscription/users | Get All User Subscriptions (Admin)
[**v1AdminSubscriptionUsersUserIdPut**](AdminApi.md#v1adminsubscriptionusersuseridput) | **PUT** /v1/admin/subscription/users/{user_id} | Assign Subscription Tier to User (Admin)


# **v1AdminAuthProvidersGet**
> V1ResultsRepoAuthProviderOut v1AdminAuthProvidersGet()

Get All Auth Providers

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();

try {
    final result = api_instance.v1AdminAuthProvidersGet();
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminAuthProvidersGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ResultsRepoAuthProviderOut**](V1ResultsRepoAuthProviderOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminAuthProvidersPost**
> V1Wrapped v1AdminAuthProvidersPost(repoAuthProviderCreate)

Create Auth Provider

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final repoAuthProviderCreate = RepoAuthProviderCreate(); // RepoAuthProviderCreate | Auth Provider

try {
    final result = api_instance.v1AdminAuthProvidersPost(repoAuthProviderCreate);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminAuthProvidersPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoAuthProviderCreate** | [**RepoAuthProviderCreate**](RepoAuthProviderCreate.md)| Auth Provider | 

### Return type

[**V1Wrapped**](V1Wrapped.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminAuthProvidersSlugDelete**
> v1AdminAuthProvidersSlugDelete(slug, force)

Delete Auth Provider

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final slug = slug_example; // String | Provider Slug
final force = true; // bool | Force disable instead of delete when users are linked

try {
    api_instance.v1AdminAuthProvidersSlugDelete(slug, force);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminAuthProvidersSlugDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **slug** | **String**| Provider Slug | 
 **force** | **bool**| Force disable instead of delete when users are linked | [optional] 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminAuthProvidersSlugPut**
> V1Wrapped v1AdminAuthProvidersSlugPut(slug, repoAuthProviderCreate)

Update Auth Provider

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final slug = slug_example; // String | Provider Slug
final repoAuthProviderCreate = RepoAuthProviderCreate(); // RepoAuthProviderCreate | Auth Provider

try {
    final result = api_instance.v1AdminAuthProvidersSlugPut(slug, repoAuthProviderCreate);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminAuthProvidersSlugPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **slug** | **String**| Provider Slug | 
 **repoAuthProviderCreate** | [**RepoAuthProviderCreate**](RepoAuthProviderCreate.md)| Auth Provider | 

### Return type

[**V1Wrapped**](V1Wrapped.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminCollectionsCollectionIdDelete**
> v1AdminCollectionsCollectionIdDelete(collectionId)

Delete Collection (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final collectionId = collectionId_example; // String | Collection ID

try {
    api_instance.v1AdminCollectionsCollectionIdDelete(collectionId);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminCollectionsCollectionIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **collectionId** | **String**| Collection ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminCollectionsCollectionIdMembersGet**
> List<RepoMemberDetail> v1AdminCollectionsCollectionIdMembersGet(collectionId)

Get Collection Members (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final collectionId = collectionId_example; // String | Collection ID

try {
    final result = api_instance.v1AdminCollectionsCollectionIdMembersGet(collectionId);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminCollectionsCollectionIdMembersGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **collectionId** | **String**| Collection ID | 

### Return type

[**List<RepoMemberDetail>**](RepoMemberDetail.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminCollectionsCollectionIdMembersUserIdDelete**
> v1AdminCollectionsCollectionIdMembersUserIdDelete(collectionId, userId)

Remove Collection Member (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final collectionId = collectionId_example; // String | Collection ID
final userId = userId_example; // String | User ID

try {
    api_instance.v1AdminCollectionsCollectionIdMembersUserIdDelete(collectionId, userId);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminCollectionsCollectionIdMembersUserIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **collectionId** | **String**| Collection ID | 
 **userId** | **String**| User ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminCollectionsCollectionIdMembersUserIdRolePut**
> RepoGroupMemberOut v1AdminCollectionsCollectionIdMembersUserIdRolePut(collectionId, userId, v1AssignRoleBody)

Update Collection Member Role (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final collectionId = collectionId_example; // String | Collection ID
final userId = userId_example; // String | User ID
final v1AssignRoleBody = V1AssignRoleBody(); // V1AssignRoleBody | Role assignment

try {
    final result = api_instance.v1AdminCollectionsCollectionIdMembersUserIdRolePut(collectionId, userId, v1AssignRoleBody);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminCollectionsCollectionIdMembersUserIdRolePut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **collectionId** | **String**| Collection ID | 
 **userId** | **String**| User ID | 
 **v1AssignRoleBody** | [**V1AssignRoleBody**](V1AssignRoleBody.md)| Role assignment | 

### Return type

[**RepoGroupMemberOut**](RepoGroupMemberOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminCollectionsCollectionIdRolesGet**
> List<RepoRoleOut> v1AdminCollectionsCollectionIdRolesGet(collectionId)

Get Collection Roles (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final collectionId = collectionId_example; // String | Collection ID

try {
    final result = api_instance.v1AdminCollectionsCollectionIdRolesGet(collectionId);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminCollectionsCollectionIdRolesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **collectionId** | **String**| Collection ID | 

### Return type

[**List<RepoRoleOut>**](RepoRoleOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminCollectionsGet**
> List<V1AdminCollectionSummary> v1AdminCollectionsGet()

Get All Collections (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();

try {
    final result = api_instance.v1AdminCollectionsGet();
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminCollectionsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<V1AdminCollectionSummary>**](V1AdminCollectionSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminLandingPagePut**
> V1LandingPageContent v1AdminLandingPagePut(v1LandingPageContent)

Update Landing Page Content

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final v1LandingPageContent = V1LandingPageContent(); // V1LandingPageContent | Landing Page Content

try {
    final result = api_instance.v1AdminLandingPagePut(v1LandingPageContent);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminLandingPagePut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1LandingPageContent** | [**V1LandingPageContent**](V1LandingPageContent.md)| Landing Page Content | 

### Return type

[**V1LandingPageContent**](V1LandingPageContent.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSettingsGet**
> RepoInstanceSettings v1AdminSettingsGet()

Get Instance Settings

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();

try {
    final result = api_instance.v1AdminSettingsGet();
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSettingsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RepoInstanceSettings**](RepoInstanceSettings.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSettingsPut**
> RepoInstanceSettings v1AdminSettingsPut(repoInstanceSettings)

Update Instance Settings

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final repoInstanceSettings = RepoInstanceSettings(); // RepoInstanceSettings | Instance Settings

try {
    final result = api_instance.v1AdminSettingsPut(repoInstanceSettings);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSettingsPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoInstanceSettings** | [**RepoInstanceSettings**](RepoInstanceSettings.md)| Instance Settings | 

### Return type

[**RepoInstanceSettings**](RepoInstanceSettings.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSubscriptionBulkAssignPost**
> V1BulkAssignResponse v1AdminSubscriptionBulkAssignPost()

Bulk Assign Default Subscription Tier (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();

try {
    final result = api_instance.v1AdminSubscriptionBulkAssignPost();
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionBulkAssignPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1BulkAssignResponse**](V1BulkAssignResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSubscriptionPaymentsUserIdGet**
> List<RepoPaymentEventOut> v1AdminSubscriptionPaymentsUserIdGet(userId)

Get User Payment History (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final userId = userId_example; // String | User ID

try {
    final result = api_instance.v1AdminSubscriptionPaymentsUserIdGet(userId);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionPaymentsUserIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **String**| User ID | 

### Return type

[**List<RepoPaymentEventOut>**](RepoPaymentEventOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSubscriptionTiersGet**
> List<RepoSubscriptionTierOut> v1AdminSubscriptionTiersGet()

Get All Subscription Tiers (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();

try {
    final result = api_instance.v1AdminSubscriptionTiersGet();
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionTiersGet: $e\n');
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

# **v1AdminSubscriptionTiersIdDelete**
> v1AdminSubscriptionTiersIdDelete(id)

Delete Subscription Tier (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final id = id_example; // String | Tier ID

try {
    api_instance.v1AdminSubscriptionTiersIdDelete(id);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionTiersIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Tier ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSubscriptionTiersIdPut**
> RepoSubscriptionTierOut v1AdminSubscriptionTiersIdPut(id, repoSubscriptionTierUpdate)

Update Subscription Tier (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final id = id_example; // String | Tier ID
final repoSubscriptionTierUpdate = RepoSubscriptionTierUpdate(); // RepoSubscriptionTierUpdate | Subscription Tier Update

try {
    final result = api_instance.v1AdminSubscriptionTiersIdPut(id, repoSubscriptionTierUpdate);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionTiersIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Tier ID | 
 **repoSubscriptionTierUpdate** | [**RepoSubscriptionTierUpdate**](RepoSubscriptionTierUpdate.md)| Subscription Tier Update | 

### Return type

[**RepoSubscriptionTierOut**](RepoSubscriptionTierOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSubscriptionTiersPost**
> RepoSubscriptionTierOut v1AdminSubscriptionTiersPost(repoSubscriptionTierCreate)

Create Subscription Tier (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final repoSubscriptionTierCreate = RepoSubscriptionTierCreate(); // RepoSubscriptionTierCreate | Subscription Tier

try {
    final result = api_instance.v1AdminSubscriptionTiersPost(repoSubscriptionTierCreate);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionTiersPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoSubscriptionTierCreate** | [**RepoSubscriptionTierCreate**](RepoSubscriptionTierCreate.md)| Subscription Tier | 

### Return type

[**RepoSubscriptionTierOut**](RepoSubscriptionTierOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSubscriptionUsageUserIdGet**
> ServicesUserUsageSummary v1AdminSubscriptionUsageUserIdGet(userId)

Get User Usage Summary (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final userId = userId_example; // String | User ID

try {
    final result = api_instance.v1AdminSubscriptionUsageUserIdGet(userId);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionUsageUserIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **String**| User ID | 

### Return type

[**ServicesUserUsageSummary**](ServicesUserUsageSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSubscriptionUsersGet**
> List<V1AdminUserSubscriptionResponse> v1AdminSubscriptionUsersGet()

Get All User Subscriptions (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();

try {
    final result = api_instance.v1AdminSubscriptionUsersGet();
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionUsersGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<V1AdminUserSubscriptionResponse>**](V1AdminUserSubscriptionResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1AdminSubscriptionUsersUserIdPut**
> RepoUserSubscriptionOut v1AdminSubscriptionUsersUserIdPut(userId, v1AdminAssignTierRequest)

Assign Subscription Tier to User (Admin)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = AdminApi();
final userId = userId_example; // String | User ID
final v1AdminAssignTierRequest = V1AdminAssignTierRequest(); // V1AdminAssignTierRequest | Tier assignment

try {
    final result = api_instance.v1AdminSubscriptionUsersUserIdPut(userId, v1AdminAssignTierRequest);
    print(result);
} catch (e) {
    print('Exception when calling AdminApi->v1AdminSubscriptionUsersUserIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **String**| User ID | 
 **v1AdminAssignTierRequest** | [**V1AdminAssignTierRequest**](V1AdminAssignTierRequest.md)| Tier assignment | 

### Return type

[**RepoUserSubscriptionOut**](RepoUserSubscriptionOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

