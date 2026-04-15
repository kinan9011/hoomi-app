# hoomi_api.api.ActionsApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1ActionsCreateMissingThumbnailsPost**](ActionsApi.md#v1actionscreatemissingthumbnailspost) | **POST** /v1/actions/create-missing-thumbnails | Create Missing Thumbnails
[**v1ActionsEnsureAssetIdsPost**](ActionsApi.md#v1actionsensureassetidspost) | **POST** /v1/actions/ensure-asset-ids | Ensure Asset IDs
[**v1ActionsEnsureImportRefsPost**](ActionsApi.md#v1actionsensureimportrefspost) | **POST** /v1/actions/ensure-import-refs | Ensures Import Refs
[**v1ActionsSetPrimaryPhotosPost**](ActionsApi.md#v1actionssetprimaryphotospost) | **POST** /v1/actions/set-primary-photos | Set Primary Photos
[**v1ActionsWipeInventoryPost**](ActionsApi.md#v1actionswipeinventorypost) | **POST** /v1/actions/wipe-inventory | Wipe Inventory
[**v1ActionsZeroItemTimeFieldsPost**](ActionsApi.md#v1actionszeroitemtimefieldspost) | **POST** /v1/actions/zero-item-time-fields | Zero Out Time Fields


# **v1ActionsCreateMissingThumbnailsPost**
> V1ActionAmountResult v1ActionsCreateMissingThumbnailsPost()

Create Missing Thumbnails

Creates thumbnails for items that are missing them

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ActionsApi();

try {
    final result = api_instance.v1ActionsCreateMissingThumbnailsPost();
    print(result);
} catch (e) {
    print('Exception when calling ActionsApi->v1ActionsCreateMissingThumbnailsPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ActionAmountResult**](V1ActionAmountResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ActionsEnsureAssetIdsPost**
> V1ActionAmountResult v1ActionsEnsureAssetIdsPost()

Ensure Asset IDs

Ensures all items in the database have an asset ID

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ActionsApi();

try {
    final result = api_instance.v1ActionsEnsureAssetIdsPost();
    print(result);
} catch (e) {
    print('Exception when calling ActionsApi->v1ActionsEnsureAssetIdsPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ActionAmountResult**](V1ActionAmountResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ActionsEnsureImportRefsPost**
> V1ActionAmountResult v1ActionsEnsureImportRefsPost()

Ensures Import Refs

Ensures all items in the database have an import ref

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ActionsApi();

try {
    final result = api_instance.v1ActionsEnsureImportRefsPost();
    print(result);
} catch (e) {
    print('Exception when calling ActionsApi->v1ActionsEnsureImportRefsPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ActionAmountResult**](V1ActionAmountResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ActionsSetPrimaryPhotosPost**
> V1ActionAmountResult v1ActionsSetPrimaryPhotosPost()

Set Primary Photos

Sets the first photo of each item as the primary photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ActionsApi();

try {
    final result = api_instance.v1ActionsSetPrimaryPhotosPost();
    print(result);
} catch (e) {
    print('Exception when calling ActionsApi->v1ActionsSetPrimaryPhotosPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ActionAmountResult**](V1ActionAmountResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ActionsWipeInventoryPost**
> V1ActionAmountResult v1ActionsWipeInventoryPost(v1WipeInventoryOptions)

Wipe Inventory

Deletes all items in the inventory

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ActionsApi();
final v1WipeInventoryOptions = V1WipeInventoryOptions(); // V1WipeInventoryOptions | Wipe options

try {
    final result = api_instance.v1ActionsWipeInventoryPost(v1WipeInventoryOptions);
    print(result);
} catch (e) {
    print('Exception when calling ActionsApi->v1ActionsWipeInventoryPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1WipeInventoryOptions** | [**V1WipeInventoryOptions**](V1WipeInventoryOptions.md)| Wipe options | [optional] 

### Return type

[**V1ActionAmountResult**](V1ActionAmountResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1ActionsZeroItemTimeFieldsPost**
> V1ActionAmountResult v1ActionsZeroItemTimeFieldsPost()

Zero Out Time Fields

Resets all item date fields to the beginning of the day

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = ActionsApi();

try {
    final result = api_instance.v1ActionsZeroItemTimeFieldsPost();
    print(result);
} catch (e) {
    print('Exception when calling ActionsApi->v1ActionsZeroItemTimeFieldsPost: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1ActionAmountResult**](V1ActionAmountResult.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

