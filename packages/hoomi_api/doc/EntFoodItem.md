# hoomi_api.model.EntFoodItem

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**barcode** | **String** | Barcode holds the value of the \"barcode\" field. | [optional] 
**consumedAt** | **String** | ConsumedAt holds the value of the \"consumed_at\" field. | [optional] 
**createdAt** | **String** | CreatedAt holds the value of the \"created_at\" field. | [optional] 
**description** | **String** | Description holds the value of the \"description\" field. | [optional] 
**edges** | [**EntFoodItemEdges**](EntFoodItemEdges.md) | Edges holds the relations/edges for other nodes in the graph. The values are being populated by the FoodItemQuery when eager-loading is set. | [optional] 
**expiryDate** | **String** | ExpiryDate holds the value of the \"expiry_date\" field. | [optional] 
**firedReminders** | **List<int>** | FiredReminders holds the value of the \"fired_reminders\" field. | [optional] [default to const []]
**icon** | **String** | Icon holds the value of the \"icon\" field. | [optional] 
**id** | **String** | ID of the ent. | [optional] 
**lowStockThreshold** | **int** | LowStockThreshold holds the value of the \"low_stock_threshold\" field. | [optional] 
**name** | **String** | Name holds the value of the \"name\" field. | [optional] 
**notes** | **String** | Notes holds the value of the \"notes\" field. | [optional] 
**price** | **int** | Price holds the value of the \"price\" field. | [optional] 
**quantity** | **int** | Quantity holds the value of the \"quantity\" field. | [optional] 
**unit** | [**FooditemUnit**](FooditemUnit.md) | Unit holds the value of the \"unit\" field. | [optional] 
**updatedAt** | **String** | UpdatedAt holds the value of the \"updated_at\" field. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


