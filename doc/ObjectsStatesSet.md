# exponentialcms_client.model.ObjectsStatesSet

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**objectId** | **int** |  | 
**status** | **String** | done; waiting: a workflow of the operation holds it (approval, a later time); cancelled: a workflow refused it. | 
**items** | [**List<ObjectsState>**](ObjectsState.md) | The states after the change. | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


