# hoomi_api.model.RepoItemOut

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**archived** | **bool** |  | [optional] 
**assetId** | **String** |  | [optional] 
**attachments** | [**List<RepoItemAttachment>**](RepoItemAttachment.md) |  | [optional] [default to const []]
**condition** | **String** |  | [optional] 
**createdAt** | **String** |  | [optional] 
**description** | **String** |  | [optional] 
**fields** | [**List<RepoItemField>**](RepoItemField.md) |  | [optional] [default to const []]
**id** | **String** |  | [optional] 
**imageId** | **String** |  | [optional] 
**insuranceEndDate** | **String** |  | [optional] 
**insuranceNotes** | **String** |  | [optional] 
**insurancePolicyNumber** | **String** |  | [optional] 
**insuranceProvider** | **String** |  | [optional] 
**insuranceStartDate** | **String** | Insurance (detail fields beyond what's in ItemSummary) | [optional] 
**insuranceValue** | **num** |  | [optional] 
**insured** | **bool** |  | [optional] 
**itemType** | **String** | Classification | [optional] 
**lifetimeWarranty** | **bool** | Warranty | [optional] 
**location** | [**RepoItemOutLocation**](RepoItemOutLocation.md) |  | [optional] 
**lowStockThreshold** | **int** |  | [optional] 
**manufacturer** | **String** |  | [optional] 
**modelNumber** | **String** |  | [optional] 
**name** | **String** |  | [optional] 
**notes** | **String** | Extras | [optional] 
**parent** | [**RepoItemOutParent**](RepoItemOutParent.md) |  | [optional] 
**purchaseFrom** | **String** |  | [optional] 
**purchasePrice** | **num** |  | [optional] 
**purchaseTime** | **String** | Purchase | [optional] 
**quantity** | **int** |  | [optional] 
**serialNumber** | **String** |  | [optional] 
**soldNotes** | **String** |  | [optional] 
**soldPrice** | **num** |  | [optional] 
**soldTime** | **String** | Sold | [optional] 
**soldTo** | **String** |  | [optional] 
**syncChildItemsLocations** | **bool** |  | [optional] 
**tags** | [**List<RepoTagSummary>**](RepoTagSummary.md) |  | [optional] [default to const []]
**thumbnailId** | **String** |  | [optional] 
**updatedAt** | **String** |  | [optional] 
**warrantyDetails** | **String** |  | [optional] 
**warrantyExpires** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


