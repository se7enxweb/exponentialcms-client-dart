# exponentialcms_client.model.BulkContentJob

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**type** | **String** |  | 
**state** | **String** |  | 
**description** | **String** |  | 
**mine** | **bool** |  | 
**userId** | **int** |  | 
**created** | **String** | ISO 8601. | 
**started** | **String** |  | 
**finished** | **String** |  | 
**progress** | [**BulkContentJobProgress**](BulkContentJobProgress.md) |  | 
**error** | **String** |  | 
**params** | [**Object**](.md) | Free form: the parameters or result of the job type. | 
**result** | [**Object**](.md) | Free form: the parameters or result of the job type. | 
**cancelRequested** | **bool** |  | 
**canCancel** | **bool** |  | 
**canResume** | **bool** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


