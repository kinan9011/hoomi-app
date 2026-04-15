# hoomi_api.api.MCPApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1McpConfigGet**](MCPApi.md#v1mcpconfigget) | **GET** /v1/mcp/config | Get MCP configuration
[**v1McpConfigPut**](MCPApi.md#v1mcpconfigput) | **PUT** /v1/mcp/config | Update MCP configuration


# **v1McpConfigGet**
> V1McpConfig v1McpConfigGet()

Get MCP configuration

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = MCPApi();

try {
    final result = api_instance.v1McpConfigGet();
    print(result);
} catch (e) {
    print('Exception when calling MCPApi->v1McpConfigGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**V1McpConfig**](V1McpConfig.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1McpConfigPut**
> V1McpConfig v1McpConfigPut(v1McpConfig)

Update MCP configuration

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = MCPApi();
final v1McpConfig = V1McpConfig(); // V1McpConfig | MCP configuration

try {
    final result = api_instance.v1McpConfigPut(v1McpConfig);
    print(result);
} catch (e) {
    print('Exception when calling MCPApi->v1McpConfigPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **v1McpConfig** | [**V1McpConfig**](V1McpConfig.md)| MCP configuration | 

### Return type

[**V1McpConfig**](V1McpConfig.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

