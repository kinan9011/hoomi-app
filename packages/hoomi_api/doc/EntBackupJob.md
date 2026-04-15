# hoomi_api.model.EntBackupJob

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cleanupRetries** | **int** | CleanupRetries holds the value of the \"cleanup_retries\" field. | [optional] 
**completedAt** | **String** | CompletedAt holds the value of the \"completed_at\" field. | [optional] 
**createdAt** | **String** | CreatedAt holds the value of the \"created_at\" field. | [optional] 
**destinationKeys** | **Map<String, String>** | DestinationKeys holds the value of the \"destination_keys\" field. | [optional] [default to const {}]
**edges** | [**EntBackupJobEdges**](EntBackupJobEdges.md) | Edges holds the relations/edges for other nodes in the graph. The values are being populated by the BackupJobQuery when eager-loading is set. | [optional] 
**error** | **String** | Error holds the value of the \"error\" field. | [optional] 
**fileKey** | **String** | FileKey holds the value of the \"file_key\" field. | [optional] 
**fileSize** | **int** | FileSize holds the value of the \"file_size\" field. | [optional] 
**id** | **String** | ID of the ent. | [optional] 
**mode** | [**BackupjobMode**](BackupjobMode.md) | Mode holds the value of the \"mode\" field. | [optional] 
**modules** | **List<String>** | Modules holds the value of the \"modules\" field. | [optional] [default to const []]
**progress** | [**Map<String, Object>**](Object.md) | Progress holds the value of the \"progress\" field. | [optional] [default to const {}]
**scheduleId** | **String** | ScheduleID holds the value of the \"schedule_id\" field. | [optional] 
**source_** | [**BackupjobSource**](BackupjobSource.md) | Source holds the value of the \"source\" field. | [optional] 
**startedAt** | **String** | StartedAt holds the value of the \"started_at\" field. | [optional] 
**status** | [**BackupjobStatus**](BackupjobStatus.md) | Status holds the value of the \"status\" field. | [optional] 
**strategy** | [**BackupjobStrategy**](BackupjobStrategy.md) | Strategy holds the value of the \"strategy\" field. | [optional] 
**type** | [**BackupjobType**](BackupjobType.md) | Type holds the value of the \"type\" field. | [optional] 
**updatedAt** | **String** | UpdatedAt holds the value of the \"updated_at\" field. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


