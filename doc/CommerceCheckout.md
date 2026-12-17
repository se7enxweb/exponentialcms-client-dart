# exponentialcms_client.model.CommerceCheckout

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**status** | **String** | review: the temporary order waits for confirm; placed: the order is complete; payment: a payment gateway takes over; cancelled: the checkout stopped. | 
**orderId** | **int** |  | 
**account** | [**CommerceAccount**](CommerceAccount.md) |  | 
**lines** | [**List<CommerceLine>**](CommerceLine.md) |  | [default to const []]
**orderItems** | [**List<CommerceOrderItem>**](CommerceOrderItem.md) |  | [default to const []]
**totalIncVat** | **num** |  | 
**totalExVat** | **num** |  | 
**currency** | **String** |  | 
**redirectUrl** | **String** | Where the buyer pays, when the gateway gives one. | 
**message** | **String** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


