# exponentialcms_client.model.WebhooksDelivery

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**time** | **String** | ISO 8601. | 
**delivery** | **String** | The delivery id (X-Exponential-Delivery), the same on every attempt. | 
**endpoint** | **String** |  | 
**event** | **String** |  | 
**eventId** | **String** |  | 
**objectId** | **int** |  | 
**attempt** | **int** |  | 
**status** | **int** | The HTTP status of the receiver; 0 when none answered. | 
**ms** | **int** |  | 
**result** | **String** |  | 
**error** | **String** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


