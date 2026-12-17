# exponentialcms_client.model.WorkflowsProcess

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**status** | [**WorkflowsStatus**](WorkflowsStatus.md) |  | 
**contentId** | **int** |  | 
**version** | **int** |  | 
**contentName** | **String** | null: the content is gone or the requester may not read it. | 
**contentExists** | **bool** |  | 
**userId** | **int** |  | 
**userName** | **String** |  | 
**workflowId** | **int** |  | 
**workflowName** | **String** |  | 
**step** | [**WorkflowsStep**](WorkflowsStep.md) |  | 
**created** | [**DateTime**](DateTime.md) |  | 
**modified** | [**DateTime**](DateTime.md) |  | 
**stuck** | **bool** | Not ended and idle for more than a day. | 
**approvalItemId** | **int** | The collaboration item of an approval it waits in. | 
**waitingFor** | **String** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


