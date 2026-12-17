# exponentialcms_client.model.UsersUser

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** | The content object id of the account. | 
**login** | **String** |  | 
**email** | **String** | Only for a requester who may assign roles (role/assign); null otherwise. | 
**name** | **String** |  | 
**states** | **List<String>** | The most pressing first; active when none applies. | [default to const []]
**enabled** | **bool** |  | 
**unactivated** | **bool** | Disabled and still waiting for its activation. | 
**locked** | **bool** | More failed sign-ins than [UserSettings] MaxNumberOfFailedLogin allows. | 
**failedLoginAttempts** | **int** |  | 
**loginCount** | **int** |  | 
**lastLogin** | [**DateTime**](DateTime.md) | The last sign-in or the last request after a longer pause; null: never. | 
**idleDays** | **int** | Whole days since lastLogin; null: never. | 
**object** | **String** | The state of the account's content object. | 
**mainNodeId** | **int** |  | 
**groups** | [**List<UsersGroupRef>**](UsersGroupRef.md) | The parents of its locations. | [default to const []]
**roles** | **List<String>** | The names of the roles assigned to it or to a group above it. | [default to const []]
**sharedLogin** | **int** | How many listed accounts have this login, in any case (1: only this one). | 
**sharedEmail** | **int** | How many listed accounts have this address (1: only this one); null without role/assign. | 
**maxLogin** | **int** | Simultaneous sign-ins allowed; null: no limit. | 
**created** | [**DateTime**](DateTime.md) |  | 
**modified** | [**DateTime**](DateTime.md) |  | 
**roleAssignments** | [**List<UsersRoleAssignment>**](UsersRoleAssignment.md) |  | [default to const []]
**fields** | [**List<UsersField>**](UsersField.md) |  | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


