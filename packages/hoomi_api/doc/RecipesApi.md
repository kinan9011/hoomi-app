# hoomi_api.api.RecipesApi

## Load the API package
```dart
import 'package:hoomi_api/api.dart';
```

All URIs are relative to *https://api.hoomi.app/api*

Method | HTTP request | Description
------------- | ------------- | -------------
[**v1RecipesGet**](RecipesApi.md#v1recipesget) | **GET** /v1/recipes | Get All Recipes
[**v1RecipesIdAddToListPost**](RecipesApi.md#v1recipesidaddtolistpost) | **POST** /v1/recipes/{id}/add-to-list | Add Recipe Ingredients to Shopping List
[**v1RecipesIdDelete**](RecipesApi.md#v1recipesiddelete) | **DELETE** /v1/recipes/{id} | Delete Recipe
[**v1RecipesIdFavoritePatch**](RecipesApi.md#v1recipesidfavoritepatch) | **PATCH** /v1/recipes/{id}/favorite | Toggle Recipe Favorite
[**v1RecipesIdGet**](RecipesApi.md#v1recipesidget) | **GET** /v1/recipes/{id} | Get Recipe
[**v1RecipesIdIngredientsPost**](RecipesApi.md#v1recipesidingredientspost) | **POST** /v1/recipes/{id}/ingredients | Create Recipe Ingredient
[**v1RecipesIdLinksTargetIdDelete**](RecipesApi.md#v1recipesidlinkstargetiddelete) | **DELETE** /v1/recipes/{id}/links/{targetId} | Remove Related Recipe Link
[**v1RecipesIdLinksTargetIdPost**](RecipesApi.md#v1recipesidlinkstargetidpost) | **POST** /v1/recipes/{id}/links/{targetId} | Add Related Recipe Link
[**v1RecipesIdPhotoDelete**](RecipesApi.md#v1recipesidphotodelete) | **DELETE** /v1/recipes/{id}/photo | Delete Recipe Photo
[**v1RecipesIdPhotoGet**](RecipesApi.md#v1recipesidphotoget) | **GET** /v1/recipes/{id}/photo | Serve Recipe Photo
[**v1RecipesIdPhotoPost**](RecipesApi.md#v1recipesidphotopost) | **POST** /v1/recipes/{id}/photo | Upload Recipe Photo
[**v1RecipesIdPhotosGet**](RecipesApi.md#v1recipesidphotosget) | **GET** /v1/recipes/{id}/photos | List Recipe Gallery Photos
[**v1RecipesIdPhotosPost**](RecipesApi.md#v1recipesidphotospost) | **POST** /v1/recipes/{id}/photos | Upload Recipe Gallery Photo
[**v1RecipesIdPhotosReorderPut**](RecipesApi.md#v1recipesidphotosreorderput) | **PUT** /v1/recipes/{id}/photos/reorder | Reorder Recipe Gallery Photos
[**v1RecipesIdPut**](RecipesApi.md#v1recipesidput) | **PUT** /v1/recipes/{id} | Update Recipe
[**v1RecipesIdStepsGet**](RecipesApi.md#v1recipesidstepsget) | **GET** /v1/recipes/{id}/steps | Get All Steps for a Recipe
[**v1RecipesIdStepsPost**](RecipesApi.md#v1recipesidstepspost) | **POST** /v1/recipes/{id}/steps | Create Recipe Step
[**v1RecipesIdStepsReorderPut**](RecipesApi.md#v1recipesidstepsreorderput) | **PUT** /v1/recipes/{id}/steps/reorder | Reorder Recipe Steps
[**v1RecipesIdTagsTagIdDelete**](RecipesApi.md#v1recipesidtagstagiddelete) | **DELETE** /v1/recipes/{id}/tags/{tagId} | Remove Tag from Recipe
[**v1RecipesIdTagsTagIdPost**](RecipesApi.md#v1recipesidtagstagidpost) | **POST** /v1/recipes/{id}/tags/{tagId} | Add Tag to Recipe
[**v1RecipesIngredientsIngredientIdDelete**](RecipesApi.md#v1recipesingredientsingredientiddelete) | **DELETE** /v1/recipes/ingredients/{ingredientId} | Delete Recipe Ingredient
[**v1RecipesIngredientsIngredientIdPut**](RecipesApi.md#v1recipesingredientsingredientidput) | **PUT** /v1/recipes/ingredients/{ingredientId} | Update Recipe Ingredient
[**v1RecipesPhotosPhotoIdCoverPut**](RecipesApi.md#v1recipesphotosphotoidcoverput) | **PUT** /v1/recipes/photos/{photoId}/cover | Set Recipe Gallery Photo as Cover
[**v1RecipesPhotosPhotoIdDelete**](RecipesApi.md#v1recipesphotosphotoiddelete) | **DELETE** /v1/recipes/photos/{photoId} | Delete Recipe Gallery Photo
[**v1RecipesPhotosPhotoIdFileGet**](RecipesApi.md#v1recipesphotosphotoidfileget) | **GET** /v1/recipes/photos/{photoId}/file | Serve Recipe Gallery Photo File
[**v1RecipesPhotosPhotoIdPut**](RecipesApi.md#v1recipesphotosphotoidput) | **PUT** /v1/recipes/photos/{photoId} | Update Recipe Gallery Photo Caption
[**v1RecipesPost**](RecipesApi.md#v1recipespost) | **POST** /v1/recipes | Create Recipe
[**v1RecipesStepsStepIdDelete**](RecipesApi.md#v1recipesstepsstepiddelete) | **DELETE** /v1/recipes/steps/{stepId} | Delete Recipe Step
[**v1RecipesStepsStepIdPhotoDelete**](RecipesApi.md#v1recipesstepsstepidphotodelete) | **DELETE** /v1/recipes/steps/{stepId}/photo | Delete Recipe Step Photo
[**v1RecipesStepsStepIdPhotoGet**](RecipesApi.md#v1recipesstepsstepidphotoget) | **GET** /v1/recipes/steps/{stepId}/photo | Serve Recipe Step Photo
[**v1RecipesStepsStepIdPhotoPost**](RecipesApi.md#v1recipesstepsstepidphotopost) | **POST** /v1/recipes/steps/{stepId}/photo | Upload Recipe Step Photo
[**v1RecipesStepsStepIdPut**](RecipesApi.md#v1recipesstepsstepidput) | **PUT** /v1/recipes/steps/{stepId} | Update Recipe Step
[**v1RecipesTagsGet**](RecipesApi.md#v1recipestagsget) | **GET** /v1/recipes/tags | Get All Recipe Tags
[**v1RecipesTagsPost**](RecipesApi.md#v1recipestagspost) | **POST** /v1/recipes/tags | Create Recipe Tag
[**v1RecipesTagsTagIdDelete**](RecipesApi.md#v1recipestagstagiddelete) | **DELETE** /v1/recipes/tags/{tagId} | Delete Recipe Tag
[**v1RecipesTagsTagIdPut**](RecipesApi.md#v1recipestagstagidput) | **PUT** /v1/recipes/tags/{tagId} | Update Recipe Tag


# **v1RecipesGet**
> List<RepoRecipeOut> v1RecipesGet(categoryId)

Get All Recipes

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final categoryId = categoryId_example; // String | Filter by category ID

try {
    final result = api_instance.v1RecipesGet(categoryId);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **categoryId** | **String**| Filter by category ID | [optional] 

### Return type

[**List<RepoRecipeOut>**](RepoRecipeOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdAddToListPost**
> V1AddToListResponse v1RecipesIdAddToListPost(id, v1AddToListRequest)

Add Recipe Ingredients to Shopping List

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final v1AddToListRequest = V1AddToListRequest(); // V1AddToListRequest | Add to List Request

try {
    final result = api_instance.v1RecipesIdAddToListPost(id, v1AddToListRequest);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdAddToListPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **v1AddToListRequest** | [**V1AddToListRequest**](V1AddToListRequest.md)| Add to List Request | 

### Return type

[**V1AddToListResponse**](V1AddToListResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdDelete**
> v1RecipesIdDelete(id)

Delete Recipe

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID

try {
    api_instance.v1RecipesIdDelete(id);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdFavoritePatch**
> RepoRecipeOut v1RecipesIdFavoritePatch(id)

Toggle Recipe Favorite

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID

try {
    final result = api_instance.v1RecipesIdFavoritePatch(id);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdFavoritePatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 

### Return type

[**RepoRecipeOut**](RepoRecipeOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdGet**
> RepoRecipeOut v1RecipesIdGet(id)

Get Recipe

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID

try {
    final result = api_instance.v1RecipesIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 

### Return type

[**RepoRecipeOut**](RepoRecipeOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdIngredientsPost**
> RepoRecipeIngredientOut v1RecipesIdIngredientsPost(id, repoRecipeIngredientCreate)

Create Recipe Ingredient

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final repoRecipeIngredientCreate = RepoRecipeIngredientCreate(); // RepoRecipeIngredientCreate | Ingredient Data

try {
    final result = api_instance.v1RecipesIdIngredientsPost(id, repoRecipeIngredientCreate);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdIngredientsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **repoRecipeIngredientCreate** | [**RepoRecipeIngredientCreate**](RepoRecipeIngredientCreate.md)| Ingredient Data | 

### Return type

[**RepoRecipeIngredientOut**](RepoRecipeIngredientOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdLinksTargetIdDelete**
> v1RecipesIdLinksTargetIdDelete(id, targetId)

Remove Related Recipe Link

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final targetId = targetId_example; // String | Target Recipe ID

try {
    api_instance.v1RecipesIdLinksTargetIdDelete(id, targetId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdLinksTargetIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **targetId** | **String**| Target Recipe ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdLinksTargetIdPost**
> v1RecipesIdLinksTargetIdPost(id, targetId)

Add Related Recipe Link

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final targetId = targetId_example; // String | Target Recipe ID

try {
    api_instance.v1RecipesIdLinksTargetIdPost(id, targetId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdLinksTargetIdPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **targetId** | **String**| Target Recipe ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdPhotoDelete**
> v1RecipesIdPhotoDelete(id)

Delete Recipe Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID

try {
    api_instance.v1RecipesIdPhotoDelete(id);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdPhotoDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdPhotoGet**
> v1RecipesIdPhotoGet(id)

Serve Recipe Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID

try {
    api_instance.v1RecipesIdPhotoGet(id);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdPhotoGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdPhotoPost**
> RepoRecipeOut v1RecipesIdPhotoPost(id, v1RecipesStepsStepIdPhotoPostRequest)

Upload Recipe Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final v1RecipesStepsStepIdPhotoPostRequest = V1RecipesStepsStepIdPhotoPostRequest(); // V1RecipesStepsStepIdPhotoPostRequest | 

try {
    final result = api_instance.v1RecipesIdPhotoPost(id, v1RecipesStepsStepIdPhotoPostRequest);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdPhotoPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **v1RecipesStepsStepIdPhotoPostRequest** | [**V1RecipesStepsStepIdPhotoPostRequest**](V1RecipesStepsStepIdPhotoPostRequest.md)|  | 

### Return type

[**RepoRecipeOut**](RepoRecipeOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdPhotosGet**
> List<RepoRecipePhotoOut> v1RecipesIdPhotosGet(id)

List Recipe Gallery Photos

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID

try {
    final result = api_instance.v1RecipesIdPhotosGet(id);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdPhotosGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 

### Return type

[**List<RepoRecipePhotoOut>**](RepoRecipePhotoOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdPhotosPost**
> RepoRecipePhotoOut v1RecipesIdPhotosPost(id, file, caption)

Upload Recipe Gallery Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final file = BINARY_DATA_HERE; // MultipartFile | Photo image file
final caption = caption_example; // String | Photo caption

try {
    final result = api_instance.v1RecipesIdPhotosPost(id, file, caption);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdPhotosPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **file** | **MultipartFile**| Photo image file | 
 **caption** | **String**| Photo caption | [optional] 

### Return type

[**RepoRecipePhotoOut**](RepoRecipePhotoOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdPhotosReorderPut**
> v1RecipesIdPhotosReorderPut(id, v1ReorderPhotosRequest)

Reorder Recipe Gallery Photos

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final v1ReorderPhotosRequest = V1ReorderPhotosRequest(); // V1ReorderPhotosRequest | Ordered Photo IDs

try {
    api_instance.v1RecipesIdPhotosReorderPut(id, v1ReorderPhotosRequest);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdPhotosReorderPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **v1ReorderPhotosRequest** | [**V1ReorderPhotosRequest**](V1ReorderPhotosRequest.md)| Ordered Photo IDs | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdPut**
> RepoRecipeOut v1RecipesIdPut(id, repoRecipeUpdate)

Update Recipe

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final repoRecipeUpdate = RepoRecipeUpdate(); // RepoRecipeUpdate | Recipe Data

try {
    final result = api_instance.v1RecipesIdPut(id, repoRecipeUpdate);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **repoRecipeUpdate** | [**RepoRecipeUpdate**](RepoRecipeUpdate.md)| Recipe Data | 

### Return type

[**RepoRecipeOut**](RepoRecipeOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdStepsGet**
> List<RepoRecipeStepOut> v1RecipesIdStepsGet(id)

Get All Steps for a Recipe

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID

try {
    final result = api_instance.v1RecipesIdStepsGet(id);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdStepsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 

### Return type

[**List<RepoRecipeStepOut>**](RepoRecipeStepOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdStepsPost**
> RepoRecipeStepOut v1RecipesIdStepsPost(id, repoRecipeStepCreate)

Create Recipe Step

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final repoRecipeStepCreate = RepoRecipeStepCreate(); // RepoRecipeStepCreate | Step Data

try {
    final result = api_instance.v1RecipesIdStepsPost(id, repoRecipeStepCreate);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdStepsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **repoRecipeStepCreate** | [**RepoRecipeStepCreate**](RepoRecipeStepCreate.md)| Step Data | 

### Return type

[**RepoRecipeStepOut**](RepoRecipeStepOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdStepsReorderPut**
> v1RecipesIdStepsReorderPut(id, v1ReorderStepsRequest)

Reorder Recipe Steps

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final v1ReorderStepsRequest = V1ReorderStepsRequest(); // V1ReorderStepsRequest | Ordered Step IDs

try {
    api_instance.v1RecipesIdStepsReorderPut(id, v1ReorderStepsRequest);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdStepsReorderPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **v1ReorderStepsRequest** | [**V1ReorderStepsRequest**](V1ReorderStepsRequest.md)| Ordered Step IDs | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdTagsTagIdDelete**
> v1RecipesIdTagsTagIdDelete(id, tagId)

Remove Tag from Recipe

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final tagId = tagId_example; // String | Tag ID

try {
    api_instance.v1RecipesIdTagsTagIdDelete(id, tagId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdTagsTagIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **tagId** | **String**| Tag ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIdTagsTagIdPost**
> v1RecipesIdTagsTagIdPost(id, tagId)

Add Tag to Recipe

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final id = id_example; // String | Recipe ID
final tagId = tagId_example; // String | Tag ID

try {
    api_instance.v1RecipesIdTagsTagIdPost(id, tagId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIdTagsTagIdPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| Recipe ID | 
 **tagId** | **String**| Tag ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIngredientsIngredientIdDelete**
> v1RecipesIngredientsIngredientIdDelete(ingredientId)

Delete Recipe Ingredient

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final ingredientId = ingredientId_example; // String | Ingredient ID

try {
    api_instance.v1RecipesIngredientsIngredientIdDelete(ingredientId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIngredientsIngredientIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ingredientId** | **String**| Ingredient ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesIngredientsIngredientIdPut**
> RepoRecipeIngredientOut v1RecipesIngredientsIngredientIdPut(ingredientId, repoRecipeIngredientUpdate)

Update Recipe Ingredient

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final ingredientId = ingredientId_example; // String | Ingredient ID
final repoRecipeIngredientUpdate = RepoRecipeIngredientUpdate(); // RepoRecipeIngredientUpdate | Ingredient Data

try {
    final result = api_instance.v1RecipesIngredientsIngredientIdPut(ingredientId, repoRecipeIngredientUpdate);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesIngredientsIngredientIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ingredientId** | **String**| Ingredient ID | 
 **repoRecipeIngredientUpdate** | [**RepoRecipeIngredientUpdate**](RepoRecipeIngredientUpdate.md)| Ingredient Data | 

### Return type

[**RepoRecipeIngredientOut**](RepoRecipeIngredientOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesPhotosPhotoIdCoverPut**
> v1RecipesPhotosPhotoIdCoverPut(photoId)

Set Recipe Gallery Photo as Cover

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final photoId = photoId_example; // String | Photo ID

try {
    api_instance.v1RecipesPhotosPhotoIdCoverPut(photoId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesPhotosPhotoIdCoverPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **photoId** | **String**| Photo ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesPhotosPhotoIdDelete**
> v1RecipesPhotosPhotoIdDelete(photoId)

Delete Recipe Gallery Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final photoId = photoId_example; // String | Photo ID

try {
    api_instance.v1RecipesPhotosPhotoIdDelete(photoId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesPhotosPhotoIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **photoId** | **String**| Photo ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesPhotosPhotoIdFileGet**
> v1RecipesPhotosPhotoIdFileGet(photoId)

Serve Recipe Gallery Photo File

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final photoId = photoId_example; // String | Photo ID

try {
    api_instance.v1RecipesPhotosPhotoIdFileGet(photoId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesPhotosPhotoIdFileGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **photoId** | **String**| Photo ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesPhotosPhotoIdPut**
> RepoRecipePhotoOut v1RecipesPhotosPhotoIdPut(photoId, v1UpdateGalleryPhotoRequest)

Update Recipe Gallery Photo Caption

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final photoId = photoId_example; // String | Photo ID
final v1UpdateGalleryPhotoRequest = V1UpdateGalleryPhotoRequest(); // V1UpdateGalleryPhotoRequest | Caption

try {
    final result = api_instance.v1RecipesPhotosPhotoIdPut(photoId, v1UpdateGalleryPhotoRequest);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesPhotosPhotoIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **photoId** | **String**| Photo ID | 
 **v1UpdateGalleryPhotoRequest** | [**V1UpdateGalleryPhotoRequest**](V1UpdateGalleryPhotoRequest.md)| Caption | 

### Return type

[**RepoRecipePhotoOut**](RepoRecipePhotoOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesPost**
> RepoRecipeOut v1RecipesPost(repoRecipeCreate)

Create Recipe

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final repoRecipeCreate = RepoRecipeCreate(); // RepoRecipeCreate | Recipe Data

try {
    final result = api_instance.v1RecipesPost(repoRecipeCreate);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoRecipeCreate** | [**RepoRecipeCreate**](RepoRecipeCreate.md)| Recipe Data | 

### Return type

[**RepoRecipeOut**](RepoRecipeOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesStepsStepIdDelete**
> v1RecipesStepsStepIdDelete(stepId)

Delete Recipe Step

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final stepId = stepId_example; // String | Step ID

try {
    api_instance.v1RecipesStepsStepIdDelete(stepId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesStepsStepIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **stepId** | **String**| Step ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesStepsStepIdPhotoDelete**
> v1RecipesStepsStepIdPhotoDelete(stepId)

Delete Recipe Step Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final stepId = stepId_example; // String | Step ID

try {
    api_instance.v1RecipesStepsStepIdPhotoDelete(stepId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesStepsStepIdPhotoDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **stepId** | **String**| Step ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesStepsStepIdPhotoGet**
> v1RecipesStepsStepIdPhotoGet(stepId)

Serve Recipe Step Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final stepId = stepId_example; // String | Step ID

try {
    api_instance.v1RecipesStepsStepIdPhotoGet(stepId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesStepsStepIdPhotoGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **stepId** | **String**| Step ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesStepsStepIdPhotoPost**
> RepoRecipeStepOut v1RecipesStepsStepIdPhotoPost(stepId, v1RecipesStepsStepIdPhotoPostRequest)

Upload Recipe Step Photo

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final stepId = stepId_example; // String | Step ID
final v1RecipesStepsStepIdPhotoPostRequest = V1RecipesStepsStepIdPhotoPostRequest(); // V1RecipesStepsStepIdPhotoPostRequest | 

try {
    final result = api_instance.v1RecipesStepsStepIdPhotoPost(stepId, v1RecipesStepsStepIdPhotoPostRequest);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesStepsStepIdPhotoPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **stepId** | **String**| Step ID | 
 **v1RecipesStepsStepIdPhotoPostRequest** | [**V1RecipesStepsStepIdPhotoPostRequest**](V1RecipesStepsStepIdPhotoPostRequest.md)|  | 

### Return type

[**RepoRecipeStepOut**](RepoRecipeStepOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesStepsStepIdPut**
> RepoRecipeStepOut v1RecipesStepsStepIdPut(stepId, repoRecipeStepUpdate)

Update Recipe Step

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final stepId = stepId_example; // String | Step ID
final repoRecipeStepUpdate = RepoRecipeStepUpdate(); // RepoRecipeStepUpdate | Step Data

try {
    final result = api_instance.v1RecipesStepsStepIdPut(stepId, repoRecipeStepUpdate);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesStepsStepIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **stepId** | **String**| Step ID | 
 **repoRecipeStepUpdate** | [**RepoRecipeStepUpdate**](RepoRecipeStepUpdate.md)| Step Data | 

### Return type

[**RepoRecipeStepOut**](RepoRecipeStepOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesTagsGet**
> List<RepoRecipeTagOut> v1RecipesTagsGet()

Get All Recipe Tags

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();

try {
    final result = api_instance.v1RecipesTagsGet();
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesTagsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**List<RepoRecipeTagOut>**](RepoRecipeTagOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesTagsPost**
> RepoRecipeTagOut v1RecipesTagsPost(repoRecipeTagCreate)

Create Recipe Tag

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final repoRecipeTagCreate = RepoRecipeTagCreate(); // RepoRecipeTagCreate | Tag Data

try {
    final result = api_instance.v1RecipesTagsPost(repoRecipeTagCreate);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesTagsPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **repoRecipeTagCreate** | [**RepoRecipeTagCreate**](RepoRecipeTagCreate.md)| Tag Data | 

### Return type

[**RepoRecipeTagOut**](RepoRecipeTagOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesTagsTagIdDelete**
> v1RecipesTagsTagIdDelete(tagId)

Delete Recipe Tag

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final tagId = tagId_example; // String | Tag ID

try {
    api_instance.v1RecipesTagsTagIdDelete(tagId);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesTagsTagIdDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tagId** | **String**| Tag ID | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **v1RecipesTagsTagIdPut**
> RepoRecipeTagOut v1RecipesTagsTagIdPut(tagId, repoRecipeTagUpdate)

Update Recipe Tag

### Example
```dart
import 'package:hoomi_api/api.dart';
// TODO Configure API key authorization: Bearer
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('Bearer').apiKeyPrefix = 'Bearer';

final api_instance = RecipesApi();
final tagId = tagId_example; // String | Tag ID
final repoRecipeTagUpdate = RepoRecipeTagUpdate(); // RepoRecipeTagUpdate | Tag Data

try {
    final result = api_instance.v1RecipesTagsTagIdPut(tagId, repoRecipeTagUpdate);
    print(result);
} catch (e) {
    print('Exception when calling RecipesApi->v1RecipesTagsTagIdPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tagId** | **String**| Tag ID | 
 **repoRecipeTagUpdate** | [**RepoRecipeTagUpdate**](RepoRecipeTagUpdate.md)| Tag Data | 

### Return type

[**RepoRecipeTagOut**](RepoRecipeTagOut.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

