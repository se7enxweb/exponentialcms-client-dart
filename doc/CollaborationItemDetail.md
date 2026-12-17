# exponentialcms_client.model.CollaborationItemDetail

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**type** | **String** |  | 
**typeName** | **String** |  | 
**state** | **String** |  | 
**title** | **String** |  | 
**objectId** | **int** |  | 
**version** | **int** |  | 
**authorId** | **int** |  | 
**authorName** | **String** | The name of the user who started the item. | 
**isCreator** | **bool** |  | 
**isApprover** | **bool** |  | 
**unread** | **bool** | Not opened since it changed, or messages of others not read. | 
**unreadMessages** | **int** |  | 
**messageCount** | **int** |  | 
**groupId** | **int** | The requester's group the item is filed in (0: none). | 
**groupTitle** | **String** |  | 
**created** | **String** | ISO 8601. | 
**modified** | **String** | ISO 8601. | 
**isParticipant** | **bool** | false: a filter of collaboration/item/access let the requester in. | 
**participants** | [**List<CollaborationParticipant>**](CollaborationParticipant.md) |  | [default to const []]
**messages** | [**List<CollaborationMessage>**](CollaborationMessage.md) | Oldest first. | [default to const []]
**messageTotal** | **int** |  | 
**messageOffset** | **int** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


