# exponentialcms_client.model.EventsEvent

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**position** | **String** | The cursor after this event. | 
**id** | **String** |  | 
**event** | **String** |  | 
**time** | **String** |  | 
**objectId** | **int** |  | 
**remoteId** | **String** |  | 
**version** | **int** |  | 
**classIdentifier** | **String** |  | 
**name** | **String** |  | 
**language** | **String** |  | 
**languages** | **List<String>** |  | [default to const []]
**nodeIds** | **List<int>** |  | [default to const []]
**mainNodeId** | **int** |  | 
**parentNodeIds** | **List<int>** |  | [default to const []]
**oldParentNodeId** | **int** |  | 
**newParentNodeId** | **int** |  | 
**mutation** | **String** |  | 
**migration** | **String** | The migration that made the change. | 
**objectIds** | **List<int>** | The objects of a migration's summary event. | [default to const []]
**purgeTags** | **List<String>** | The cache tags the event may have made stale. | [default to const []]
**data** | [**Object**](.md) | The declared fields of an event of a package kind, or of a cache clear. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


