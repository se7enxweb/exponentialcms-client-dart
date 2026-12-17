# exponentialcms_client.model.EditorialLock

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**objectId** | **int** |  | 
**language** | **String** |  | 
**held** | **bool** | Somebody holds the object in the language now. | 
**userId** | **int** | The holder. | 
**userName** | **String** |  | 
**acquired** | **String** | ISO 8601. | 
**expires** | **String** | ISO 8601: the lock ends then unless it is extended. | 
**mine** | **bool** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


