# hoomi_api.model.EntRecipeEdges

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**category** | [**EntFoodCategory**](EntFoodCategory.md) | Category holds the value of the category edge. | [optional] 
**group** | [**EntGroup**](EntGroup.md) | Group holds the value of the group edge. | [optional] 
**ingredients** | [**List<EntRecipeIngredient>**](EntRecipeIngredient.md) | Ingredients holds the value of the ingredients edge. | [optional] [default to const []]
**photos** | [**List<EntRecipePhoto>**](EntRecipePhoto.md) | Photos holds the value of the photos edge. | [optional] [default to const []]
**relatedRecipes** | [**List<EntRecipe>**](EntRecipe.md) | RelatedRecipes holds the value of the related_recipes edge. | [optional] [default to const []]
**steps** | [**List<EntRecipeStep>**](EntRecipeStep.md) | Steps holds the value of the steps edge. | [optional] [default to const []]
**tags** | [**List<EntPantryTag>**](EntPantryTag.md) | Tags holds the value of the tags edge. | [optional] [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


