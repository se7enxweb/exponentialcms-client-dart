# exponentialcms_client.model.WebhooksReplayRequest

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**delivery** | **String** | One delivery (X-Exponential-Delivery). | [optional] 
**endpoint** | **String** | With from and to: the deliveries of this end point. | [optional] 
**from** | [**DateTime**](DateTime.md) | ISO 8601, inclusive. | [optional] 
**to** | [**DateTime**](DateTime.md) | ISO 8601, inclusive; at most 7 days after from. | [optional] 
**result** | **String** | Which deliveries of the range, by their last attempt. | [optional] [default to 'gave-up']

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


