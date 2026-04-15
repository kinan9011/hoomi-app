# hoomi_api.model.EntBackupSchedule

## Load the model package
```dart
import 'package:hoomi_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**createdAt** | **String** | CreatedAt holds the value of the \"created_at\" field. | [optional] 
**dayOfMonth** | **int** | DayOfMonth holds the value of the \"day_of_month\" field. | [optional] 
**dayOfWeek** | **int** | DayOfWeek holds the value of the \"day_of_week\" field. | [optional] 
**destinations** | **List<int>** | Destinations holds the value of the \"destinations\" field. | [optional] [default to const []]
**edges** | [**EntBackupScheduleEdges**](EntBackupScheduleEdges.md) | Edges holds the relations/edges for other nodes in the graph. The values are being populated by the BackupScheduleQuery when eager-loading is set. | [optional] 
**enabled** | **bool** | Enabled holds the value of the \"enabled\" field. | [optional] 
**frequency** | [**BackupscheduleFrequency**](BackupscheduleFrequency.md) | Frequency holds the value of the \"frequency\" field. | [optional] 
**id** | **String** | ID of the ent. | [optional] 
**includeAttachments** | **bool** | IncludeAttachments holds the value of the \"include_attachments\" field. | [optional] 
**modules** | **List<String>** | Modules holds the value of the \"modules\" field. | [optional] [default to const []]
**name** | **String** | Name holds the value of the \"name\" field. | [optional] 
**retentionCount** | **int** | RetentionCount holds the value of the \"retention_count\" field. | [optional] 
**timeOfDay** | **String** | TimeOfDay holds the value of the \"time_of_day\" field. | [optional] 
**updatedAt** | **String** | UpdatedAt holds the value of the \"updated_at\" field. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


