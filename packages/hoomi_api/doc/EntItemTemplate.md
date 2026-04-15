# hoomi_api.model.EntItemTemplate

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**createdAt** | **String** | CreatedAt holds the value of the \"created_at\" field. | [optional] 
**defaultDescription** | **String** | Default description for items created from this template | [optional] 
**defaultInsured** | **bool** | DefaultInsured holds the value of the \"default_insured\" field. | [optional] 
**defaultLifetimeWarranty** | **bool** | DefaultLifetimeWarranty holds the value of the \"default_lifetime_warranty\" field. | [optional] 
**defaultManufacturer** | **String** | DefaultManufacturer holds the value of the \"default_manufacturer\" field. | [optional] 
**defaultModelNumber** | **String** | Default model number for items created from this template | [optional] 
**defaultName** | **String** | Default name template for items (can use placeholders) | [optional] 
**defaultQuantity** | **int** | DefaultQuantity holds the value of the \"default_quantity\" field. | [optional] 
**defaultTagIds** | **List<String>** | Default tag IDs for items created from this template | [optional] [default to const []]
**defaultWarrantyDetails** | **String** | DefaultWarrantyDetails holds the value of the \"default_warranty_details\" field. | [optional] 
**description** | **String** | Description holds the value of the \"description\" field. | [optional] 
**edges** | [**EntItemTemplateEdges**](EntItemTemplateEdges.md) | Edges holds the relations/edges for other nodes in the graph. The values are being populated by the ItemTemplateQuery when eager-loading is set. | [optional] 
**id** | **String** | ID of the ent. | [optional] 
**includePurchaseFields** | **bool** | Whether to include purchase fields in items created from this template | [optional] 
**includeSoldFields** | **bool** | Whether to include sold fields in items created from this template | [optional] 
**includeWarrantyFields** | **bool** | Whether to include warranty fields in items created from this template | [optional] 
**name** | **String** | Name holds the value of the \"name\" field. | [optional] 
**notes** | **String** | Notes holds the value of the \"notes\" field. | [optional] 
**updatedAt** | **String** | UpdatedAt holds the value of the \"updated_at\" field. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


