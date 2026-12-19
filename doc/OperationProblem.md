# exponentialcms_client.model.OperationProblem

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** |  | 
**title** | **String** |  | 
**status** | **int** |  | 
**detail** | **String** |  | [optional] 
**code** | **String** |  | 
**requestId** | **String** |  | [optional] 
**errors** | [**List<OperationProblemErrorsInner>**](OperationProblemErrorsInner.md) | With code invalid (and some others): what failed, as sentences or as field and message. | [optional] [default to const []]
**currentVersion** | **int** | With code conflict of a publish with expectedVersion: the version published now. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


