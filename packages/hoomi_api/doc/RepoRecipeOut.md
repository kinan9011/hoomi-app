# hoomi_api.model.RepoRecipeOut

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**category** | [**RepoFoodCategoryOut**](RepoFoodCategoryOut.md) |  | [optional] 
**cookTime** | **int** |  | [optional] 
**coverUrl** | **String** |  | [optional] 
**createdAt** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**id** | **String** |  | [optional] 
**imagePath** | **String** |  | [optional] 
**importedAt** | **String** |  | [optional] 
**ingredientCount** | **int** |  | [optional] 
**ingredients** | [**List<RepoRecipeIngredientOut>**](RepoRecipeIngredientOut.md) |  | [optional] [default to const []]
**instructions** | **String** |  | [optional] 
**isFavorite** | **bool** |  | [optional] 
**name** | **String** |  | [optional] 
**photos** | [**List<RepoRecipePhotoOut>**](RepoRecipePhotoOut.md) |  | [optional] [default to const []]
**prepTime** | **int** |  | [optional] 
**readiness** | [**RepoRecipeReadiness**](RepoRecipeReadiness.md) |  | [optional] 
**relatedRecipes** | [**List<RepoRecipeOutSummary>**](RepoRecipeOutSummary.md) |  | [optional] [default to const []]
**servings** | **int** |  | [optional] 
**sourceName** | **String** |  | [optional] 
**sourceType** | **String** |  | [optional] 
**sourceUrl** | **String** |  | [optional] 
**steps** | [**List<RepoRecipeStepOut>**](RepoRecipeStepOut.md) |  | [optional] [default to const []]
**tags** | [**List<RepoRecipeTagOut>**](RepoRecipeTagOut.md) |  | [optional] [default to const []]
**totalStepTime** | **int** |  | [optional] 
**updatedAt** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


