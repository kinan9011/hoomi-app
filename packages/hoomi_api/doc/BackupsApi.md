# hoomi_api.api.BackupsApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1BackupsExportPost**](BackupsApi.md#v1backupsexportpost) | **POST** /v1/backups/export | Start a backup export
[**v1BackupsFilesGet**](BackupsApi.md#v1backupsfilesget) | **GET** /v1/backups/files | List backup files
[**v1BackupsFilesIdDelete**](BackupsApi.md#v1backupsfilesiddelete) | **DELETE** /v1/backups/files/{id} | Delete a backup file
[**v1BackupsFilesIdGet**](BackupsApi.md#v1backupsfilesidget) | **GET** /v1/backups/files/{id} | Download a backup file
[**v1BackupsImportPost**](BackupsApi.md#v1backupsimportpost) | **POST** /v1/backups/import | Start a backup import
[**v1BackupsJobsGet**](BackupsApi.md#v1backupsjobsget) | **GET** /v1/backups/jobs | List backup jobs
[**v1BackupsJobsIdCancelPost**](BackupsApi.md#v1backupsjobsidcancelpost) | **POST** /v1/backups/jobs/{id}/cancel | Cancel a backup job
[**v1BackupsJobsIdGet**](BackupsApi.md#v1backupsjobsidget) | **GET** /v1/backups/jobs/{id} | Get backup job status
[**v1BackupsModulesGet**](BackupsApi.md#v1backupsmodulesget) | **GET** /v1/backups/modules | List available backup modules
[**v1BackupsSchedulesGet**](BackupsApi.md#v1backupsschedulesget) | **GET** /v1/backups/schedules | List backup schedules
[**v1BackupsSchedulesIdDelete**](BackupsApi.md#v1backupsschedulesiddelete) | **DELETE** /v1/backups/schedules/{id} | Delete backup schedule
[**v1BackupsSchedulesIdGet**](BackupsApi.md#v1backupsschedulesidget) | **GET** /v1/backups/schedules/{id} | Get backup schedule
[**v1BackupsSchedulesIdPut**](BackupsApi.md#v1backupsschedulesidput) | **PUT** /v1/backups/schedules/{id} | Update backup schedule
[**v1BackupsSchedulesIdTestDestinationsPost**](BackupsApi.md#v1backupsschedulesidtestdestinationspost) | **POST** /v1/backups/schedules/{id}/test-destinations | Test schedule destinations
[**v1BackupsSchedulesPost**](BackupsApi.md#v1backupsschedulespost) | **POST** /v1/backups/schedules | Create backup schedule
[**v1BackupsSettingsGet**](BackupsApi.md#v1backupssettingsget) | **GET** /v1/backups/settings | Get backup settings (deprecated)
[**v1BackupsSettingsPut**](BackupsApi.md#v1backupssettingsput) | **PUT** /v1/backups/settings | Update backup settings (deprecated)
[**v1BackupsValidatePost**](BackupsApi.md#v1backupsvalidatepost) | **POST** /v1/backups/validate | Validate a backup archive


# **v1BackupsExportPost**
> V1JobIDResponse v1BackupsExportPost(body)

Start a backup export

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final body = Object(); // Object | Export options

try {
    final result = api_instance.v1BackupsExportPost(body);
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsExportPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **Object**| Export options | 

### Return type

[**V1JobIDResponse**](V1JobIDResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsFilesGet**
> List<RepoBackupJobOut> v1BackupsFilesGet()

List backup files

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();

try {
    final result = api_instance.v1BackupsFilesGet();
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsFilesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoBackupJobOut>**](RepoBackupJobOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsFilesIdDelete**
> v1BackupsFilesIdDelete(id)

Delete a backup file

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final id = id_example; // String | Job ID

try {
    api_instance.v1BackupsFilesIdDelete(id);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsFilesIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Job ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsFilesIdGet**
> v1BackupsFilesIdGet(id)

Download a backup file

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final id = id_example; // String | Job ID

try {
    api_instance.v1BackupsFilesIdGet(id);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsFilesIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Job ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsImportPost**
> V1JobIDResponse v1BackupsImportPost(file, strategy, modules)

Start a backup import

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final file = BINARY_DATA_HERE; // MultipartFile | Backup ZIP archive
final strategy = strategy_example; // String | Import strategy
final modules = modules_example; // String | JSON array of module IDs

try {
    final result = api_instance.v1BackupsImportPost(file, strategy, modules);
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsImportPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **file** | **MultipartFile**| Backup ZIP archive | 
 **strategy** | **String**| Import strategy | 
 **modules** | **String**| JSON array of module IDs | [optional] 

### Return type

[**V1JobIDResponse**](V1JobIDResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsJobsGet**
> List<RepoBackupJobOut> v1BackupsJobsGet()

List backup jobs

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();

try {
    final result = api_instance.v1BackupsJobsGet();
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsJobsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoBackupJobOut>**](RepoBackupJobOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsJobsIdCancelPost**
> v1BackupsJobsIdCancelPost(id)

Cancel a backup job

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final id = id_example; // String | Job ID

try {
    api_instance.v1BackupsJobsIdCancelPost(id);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsJobsIdCancelPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Job ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsJobsIdGet**
> RepoBackupJobOut v1BackupsJobsIdGet(id)

Get backup job status

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final id = id_example; // String | Job ID

try {
    final result = api_instance.v1BackupsJobsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsJobsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Job ID | 

### Return type

[**RepoBackupJobOut**](RepoBackupJobOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsModulesGet**
> List<String> v1BackupsModulesGet()

List available backup modules

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();

try {
    final result = api_instance.v1BackupsModulesGet();
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsModulesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**List<String>**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsSchedulesGet**
> List<KernelBackupScheduleOut> v1BackupsSchedulesGet()

List backup schedules

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();

try {
    final result = api_instance.v1BackupsSchedulesGet();
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsSchedulesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<KernelBackupScheduleOut>**](KernelBackupScheduleOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsSchedulesIdDelete**
> v1BackupsSchedulesIdDelete(id)

Delete backup schedule

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final id = id_example; // String | Schedule ID

try {
    api_instance.v1BackupsSchedulesIdDelete(id);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsSchedulesIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Schedule ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsSchedulesIdGet**
> KernelBackupScheduleOut v1BackupsSchedulesIdGet(id)

Get backup schedule

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final id = id_example; // String | Schedule ID

try {
    final result = api_instance.v1BackupsSchedulesIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsSchedulesIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Schedule ID | 

### Return type

[**KernelBackupScheduleOut**](KernelBackupScheduleOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsSchedulesIdPut**
> KernelBackupScheduleOut v1BackupsSchedulesIdPut(id, kernelBackupScheduleInput)

Update backup schedule

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final id = id_example; // String | Schedule ID
final kernelBackupScheduleInput = KernelBackupScheduleInput(); // KernelBackupScheduleInput | Schedule input

try {
    final result = api_instance.v1BackupsSchedulesIdPut(id, kernelBackupScheduleInput);
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsSchedulesIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Schedule ID | 
 **kernelBackupScheduleInput** | [**KernelBackupScheduleInput**](KernelBackupScheduleInput.md)| Schedule input | 

### Return type

[**KernelBackupScheduleOut**](KernelBackupScheduleOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsSchedulesIdTestDestinationsPost**
> Map<String, String> v1BackupsSchedulesIdTestDestinationsPost(id)

Test schedule destinations

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final id = id_example; // String | Schedule ID

try {
    final result = api_instance.v1BackupsSchedulesIdTestDestinationsPost(id);
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsSchedulesIdTestDestinationsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Schedule ID | 

### Return type

**Map<String, String>**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsSchedulesPost**
> KernelBackupScheduleOut v1BackupsSchedulesPost(kernelBackupScheduleInput)

Create backup schedule

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final kernelBackupScheduleInput = KernelBackupScheduleInput(); // KernelBackupScheduleInput | Schedule input

try {
    final result = api_instance.v1BackupsSchedulesPost(kernelBackupScheduleInput);
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsSchedulesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kernelBackupScheduleInput** | [**KernelBackupScheduleInput**](KernelBackupScheduleInput.md)| Schedule input | 

### Return type

[**KernelBackupScheduleOut**](KernelBackupScheduleOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1BackupsSettingsGet**
> v1BackupsSettingsGet()

Get backup settings (deprecated)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();

try {
    api_instance.v1BackupsSettingsGet();
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsSettingsGet: $e\n');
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

# **v1BackupsSettingsPut**
> v1BackupsSettingsPut()

Update backup settings (deprecated)

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();

try {
    api_instance.v1BackupsSettingsPut();
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsSettingsPut: $e\n');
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

# **v1BackupsValidatePost**
> KernelBackupManifest v1BackupsValidatePost(file)

Validate a backup archive

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = BackupsApi();
final file = BINARY_DATA_HERE; // MultipartFile | Backup ZIP archive

try {
    final result = api_instance.v1BackupsValidatePost(file);
    print(result);
} catch (e) {
    print('Exception when calling BackupsApi->v1BackupsValidatePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **file** | **MultipartFile**| Backup ZIP archive | 

### Return type

[**KernelBackupManifest**](KernelBackupManifest.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

