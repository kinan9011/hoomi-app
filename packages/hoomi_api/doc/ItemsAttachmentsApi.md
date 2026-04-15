# hoomi_api.api.ItemsAttachmentsApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ItemsIdAttachmentsAttachmentIdDelete**](ItemsAttachmentsApi.md#v1itemsidattachmentsattachmentiddelete) | **DELETE** /v1/items/{id}/attachments/{attachment_id} | Delete Item Attachment
[**v1ItemsIdAttachmentsAttachmentIdGet**](ItemsAttachmentsApi.md#v1itemsidattachmentsattachmentidget) | **GET** /v1/items/{id}/attachments/{attachment_id} | Get Item Attachment
[**v1ItemsIdAttachmentsAttachmentIdPut**](ItemsAttachmentsApi.md#v1itemsidattachmentsattachmentidput) | **PUT** /v1/items/{id}/attachments/{attachment_id} | Update Item Attachment
[**v1ItemsIdAttachmentsPost**](ItemsAttachmentsApi.md#v1itemsidattachmentspost) | **POST** /v1/items/{id}/attachments | Create Item Attachment


# **v1ItemsIdAttachmentsAttachmentIdDelete**
> v1ItemsIdAttachmentsAttachmentIdDelete(id, attachmentId)

Delete Item Attachment

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsAttachmentsApi();
final id = id_example; // String | Item ID
final attachmentId = attachmentId_example; // String | Attachment ID

try {
    api_instance.v1ItemsIdAttachmentsAttachmentIdDelete(id, attachmentId);
} catch (e) {
    print('Exception when calling ItemsAttachmentsApi->v1ItemsIdAttachmentsAttachmentIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **attachmentId** | **String**| Attachment ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdAttachmentsAttachmentIdGet**
> V1ItemAttachmentToken v1ItemsIdAttachmentsAttachmentIdGet(id, attachmentId)

Get Item Attachment

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsAttachmentsApi();
final id = id_example; // String | Item ID
final attachmentId = attachmentId_example; // String | Attachment ID

try {
    final result = api_instance.v1ItemsIdAttachmentsAttachmentIdGet(id, attachmentId);
    print(result);
} catch (e) {
    print('Exception when calling ItemsAttachmentsApi->v1ItemsIdAttachmentsAttachmentIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **attachmentId** | **String**| Attachment ID | 

### Return type

[**V1ItemAttachmentToken**](V1ItemAttachmentToken.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/octet-stream

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdAttachmentsAttachmentIdPut**
> RepoItemOut v1ItemsIdAttachmentsAttachmentIdPut(id, attachmentId, repoItemAttachmentUpdate)

Update Item Attachment

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsAttachmentsApi();
final id = id_example; // String | Item ID
final attachmentId = attachmentId_example; // String | Attachment ID
final repoItemAttachmentUpdate = RepoItemAttachmentUpdate(); // RepoItemAttachmentUpdate | Attachment Update

try {
    final result = api_instance.v1ItemsIdAttachmentsAttachmentIdPut(id, attachmentId, repoItemAttachmentUpdate);
    print(result);
} catch (e) {
    print('Exception when calling ItemsAttachmentsApi->v1ItemsIdAttachmentsAttachmentIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **attachmentId** | **String**| Attachment ID | 
 **repoItemAttachmentUpdate** | [**RepoItemAttachmentUpdate**](RepoItemAttachmentUpdate.md)| Attachment Update | 

### Return type

[**RepoItemOut**](RepoItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ItemsIdAttachmentsPost**
> RepoItemOut v1ItemsIdAttachmentsPost(id, file, name, type, primary)

Create Item Attachment

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ItemsAttachmentsApi();
final id = id_example; // String | Item ID
final file = BINARY_DATA_HERE; // MultipartFile | File attachment
final name = name_example; // String | name of the file including extension
final type = type_example; // String | Type of file
final primary = true; // bool | Is this the primary attachment

try {
    final result = api_instance.v1ItemsIdAttachmentsPost(id, file, name, type, primary);
    print(result);
} catch (e) {
    print('Exception when calling ItemsAttachmentsApi->v1ItemsIdAttachmentsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Item ID | 
 **file** | **MultipartFile**| File attachment | 
 **name** | **String**| name of the file including extension | 
 **type** | **String**| Type of file | [optional] 
 **primary** | **bool**| Is this the primary attachment | [optional] 

### Return type

[**RepoItemOut**](RepoItemOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

