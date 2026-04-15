# hoomi_api.api.GroupApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1GroupsAllGet**](GroupApi.md#v1groupsallget) | **GET** /v1/groups/all | Get All Groups
[**v1GroupsDelete**](GroupApi.md#v1groupsdelete) | **DELETE** /v1/groups | Delete Group
[**v1GroupsGet**](GroupApi.md#v1groupsget) | **GET** /v1/groups | Get Group
[**v1GroupsInvitationsGet**](GroupApi.md#v1groupsinvitationsget) | **GET** /v1/groups/invitations | Get All Group Invitations
[**v1GroupsInvitationsIdDelete**](GroupApi.md#v1groupsinvitationsiddelete) | **DELETE** /v1/groups/invitations/{id} | Delete Group Invitation
[**v1GroupsInvitationsIdPost**](GroupApi.md#v1groupsinvitationsidpost) | **POST** /v1/groups/invitations/{id} | Accept Group Invitation
[**v1GroupsInvitationsPost**](GroupApi.md#v1groupsinvitationspost) | **POST** /v1/groups/invitations | Create Group Invitation
[**v1GroupsMembersGet**](GroupApi.md#v1groupsmembersget) | **GET** /v1/groups/members | Get All Group Members
[**v1GroupsMembersPost**](GroupApi.md#v1groupsmemberspost) | **POST** /v1/groups/members | Add User to Group
[**v1GroupsMembersUserIdDelete**](GroupApi.md#v1groupsmembersuseriddelete) | **DELETE** /v1/groups/members/{user_id} | Remove User from Group
[**v1GroupsPost**](GroupApi.md#v1groupspost) | **POST** /v1/groups | Create Group
[**v1GroupsPut**](GroupApi.md#v1groupsput) | **PUT** /v1/groups | Update Group
[**v1GroupsSettingsRequire2faPut**](GroupApi.md#v1groupssettingsrequire2faput) | **PUT** /v1/groups/settings/require-2fa | Update Group 2FA Requirement
[**v1GroupsStorageGet**](GroupApi.md#v1groupsstorageget) | **GET** /v1/groups/storage | Get Group Storage Usage
[**v1GroupsStoragePut**](GroupApi.md#v1groupsstorageput) | **PUT** /v1/groups/storage | Update Group Storage Limit


# **v1GroupsAllGet**
> List<RepoGroup> v1GroupsAllGet()

Get All Groups

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();

try {
    final result = api_instance.v1GroupsAllGet();
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsAllGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoGroup>**](RepoGroup.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsDelete**
> v1GroupsDelete()

Delete Group

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();

try {
    api_instance.v1GroupsDelete();
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsDelete: $e\n');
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

# **v1GroupsGet**
> RepoGroup v1GroupsGet()

Get Group

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();

try {
    final result = api_instance.v1GroupsGet();
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RepoGroup**](RepoGroup.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsInvitationsGet**
> List<RepoGroupInvitation> v1GroupsInvitationsGet()

Get All Group Invitations

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();

try {
    final result = api_instance.v1GroupsInvitationsGet();
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsInvitationsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoGroupInvitation>**](RepoGroupInvitation.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsInvitationsIdDelete**
> v1GroupsInvitationsIdDelete(id)

Delete Group Invitation

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final id = id_example; // String | Invitation ID

try {
    api_instance.v1GroupsInvitationsIdDelete(id);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsInvitationsIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Invitation ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsInvitationsIdPost**
> V1GroupAcceptInvitationResponse v1GroupsInvitationsIdPost(id)

Accept Group Invitation

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final id = id_example; // String | Invitation Token

try {
    final result = api_instance.v1GroupsInvitationsIdPost(id);
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsInvitationsIdPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Invitation Token | 

### Return type

[**V1GroupAcceptInvitationResponse**](V1GroupAcceptInvitationResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsInvitationsPost**
> V1GroupInvitation v1GroupsInvitationsPost(v1GroupInvitationCreate)

Create Group Invitation

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final v1GroupInvitationCreate = V1GroupInvitationCreate(); // V1GroupInvitationCreate | User Data

try {
    final result = api_instance.v1GroupsInvitationsPost(v1GroupInvitationCreate);
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsInvitationsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1GroupInvitationCreate** | [**V1GroupInvitationCreate**](V1GroupInvitationCreate.md)| User Data | 

### Return type

[**V1GroupInvitation**](V1GroupInvitation.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsMembersGet**
> List<RepoUserSummary> v1GroupsMembersGet()

Get All Group Members

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();

try {
    final result = api_instance.v1GroupsMembersGet();
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsMembersGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoUserSummary>**](RepoUserSummary.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsMembersPost**
> v1GroupsMembersPost(v1GroupMemberAdd)

Add User to Group

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final v1GroupMemberAdd = V1GroupMemberAdd(); // V1GroupMemberAdd | User ID

try {
    api_instance.v1GroupsMembersPost(v1GroupMemberAdd);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsMembersPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1GroupMemberAdd** | [**V1GroupMemberAdd**](V1GroupMemberAdd.md)| User ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsMembersUserIdDelete**
> v1GroupsMembersUserIdDelete(userId)

Remove User from Group

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final userId = userId_example; // String | User ID

try {
    api_instance.v1GroupsMembersUserIdDelete(userId);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsMembersUserIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **String**| User ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsPost**
> RepoGroup v1GroupsPost(v1CreateRequest)

Create Group

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final v1CreateRequest = V1CreateRequest(); // V1CreateRequest | Create group request

try {
    final result = api_instance.v1GroupsPost(v1CreateRequest);
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1CreateRequest** | [**V1CreateRequest**](V1CreateRequest.md)| Create group request | 

### Return type

[**RepoGroup**](RepoGroup.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsPut**
> RepoGroup v1GroupsPut(repoGroupUpdate)

Update Group

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final repoGroupUpdate = RepoGroupUpdate(); // RepoGroupUpdate | User Data

try {
    final result = api_instance.v1GroupsPut(repoGroupUpdate);
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoGroupUpdate** | [**RepoGroupUpdate**](RepoGroupUpdate.md)| User Data | 

### Return type

[**RepoGroup**](RepoGroup.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsSettingsRequire2faPut**
> v1GroupsSettingsRequire2faPut(body)

Update Group 2FA Requirement

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final body = Object(); // Object | 2FA requirement

try {
    api_instance.v1GroupsSettingsRequire2faPut(body);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsSettingsRequire2faPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **Object**| 2FA requirement | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsStorageGet**
> RepoGroupStorageInfo v1GroupsStorageGet()

Get Group Storage Usage

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();

try {
    final result = api_instance.v1GroupsStorageGet();
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsStorageGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RepoGroupStorageInfo**](RepoGroupStorageInfo.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1GroupsStoragePut**
> RepoGroupStorageInfo v1GroupsStoragePut(repoGroupStorageLimitUpdate)

Update Group Storage Limit

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = GroupApi();
final repoGroupStorageLimitUpdate = RepoGroupStorageLimitUpdate(); // RepoGroupStorageLimitUpdate | Storage Limit

try {
    final result = api_instance.v1GroupsStoragePut(repoGroupStorageLimitUpdate);
    print(result);
} catch (e) {
    print('Exception when calling GroupApi->v1GroupsStoragePut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoGroupStorageLimitUpdate** | [**RepoGroupStorageLimitUpdate**](RepoGroupStorageLimitUpdate.md)| Storage Limit | 

### Return type

[**RepoGroupStorageInfo**](RepoGroupStorageInfo.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

