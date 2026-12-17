# exponentialcms_client.model.CommerceOrderDetail

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**orderNr** | **int** |  | 
**created** | **String** |  | 
**status** | **String** |  | 
**statusModified** | **String** |  | 
**archived** | **bool** |  | 
**currency** | **String** |  | 
**totalIncVat** | **num** |  | 
**totalExVat** | **num** |  | 
**lines** | [**List<CommerceLine>**](CommerceLine.md) |  | [default to const []]
**orderItems** | [**List<CommerceOrderItem>**](CommerceOrderItem.md) |  | [default to const []]
**history** | [**List<CommerceStatusChange>**](CommerceStatusChange.md) | The status changes, newest first. | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


