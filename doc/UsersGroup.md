# exponentialcms_client.model.UsersGroup

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**nodeId** | **int** |  | 
**objectId** | **int** |  | 
**name** | **String** |  | 
**parentNodeId** | **int** |  | 
**depth** | **int** | Below the users root: 1 for its direct groups. | 
**memberCount** | **int** | Accounts placed directly in the group. | 
**subgroupCount** | **int** |  | 
**roles** | [**List<UsersGroupRole>**](UsersGroupRole.md) | Roles assigned to the group itself. | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


