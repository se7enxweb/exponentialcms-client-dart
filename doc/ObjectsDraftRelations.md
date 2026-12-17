# exponentialcms_client.model.ObjectsDraftRelations

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**objectId** | **int** |  | 
**version** | **int** |  | 
**changed** | **List<int>** | The ids added or removed. | [default to const []]
**skipped** | **List<int>** | Ids left as they were: the object itself, a relation the draft has already (add), or one it does not have (remove). | [default to const []]
**items** | [**List<ObjectsRelation>**](ObjectsRelation.md) | The draft's relations after the change (out), those the requester may read. | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


