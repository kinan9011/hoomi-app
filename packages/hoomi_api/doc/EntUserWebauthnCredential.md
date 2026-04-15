# hoomi_api.model.EntUserWebauthnCredential

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**aaguid** | **List<int>** | Aaguid holds the value of the \"aaguid\" field. | [optional] [default to const []]
**attestationType** | **String** | AttestationType holds the value of the \"attestation_type\" field. | [optional] 
**createdAt** | **String** | CreatedAt holds the value of the \"created_at\" field. | [optional] 
**credentialId** | **List<int>** | CredentialID holds the value of the \"credential_id\" field. | [optional] [default to const []]
**edges** | [**EntUserWebauthnCredentialEdges**](EntUserWebauthnCredentialEdges.md) | Edges holds the relations/edges for other nodes in the graph. The values are being populated by the UserWebauthnCredentialQuery when eager-loading is set. | [optional] 
**id** | **String** | ID of the ent. | [optional] 
**lastUsedAt** | **String** | LastUsedAt holds the value of the \"last_used_at\" field. | [optional] 
**name** | **String** | Name holds the value of the \"name\" field. | [optional] 
**publicKey** | **List<int>** | PublicKey holds the value of the \"public_key\" field. | [optional] [default to const []]
**signCount** | **int** | SignCount holds the value of the \"sign_count\" field. | [optional] 
**updatedAt** | **String** | UpdatedAt holds the value of the \"updated_at\" field. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


