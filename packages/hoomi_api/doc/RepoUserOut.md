# hoomi_api.model.RepoUserOut

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**defaultGroupId** | **String** |  | [optional] 
**email** | **String** |  | [optional] 
**groupIds** | **List<String>** |  | [optional] [default to const []]
**groupRole** | **String** |  | [optional] 
**id** | **String** |  | [optional] 
**isBlocked** | **bool** |  | [optional] 
**isOwner** | **bool** |  | [optional] 
**isSuperuser** | **bool** |  | [optional] 
**name** | **String** |  | [optional] 
**oidcIssuer** | **String** |  | [optional] 
**oidcSubject** | **String** |  | [optional] 
**permissions** | **List<String>** | Per-group RBAC fields (populated from request context, not from DB) | [optional] [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


