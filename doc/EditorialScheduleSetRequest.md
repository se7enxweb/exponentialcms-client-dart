# exponentialcms_client.model.EditorialScheduleSetRequest

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**publishAt** | [**DateTime**](DateTime.md) | ISO 8601; null or missing: now (a future date the draft carries is set to now). | [optional] 
**takeDownAt** | [**DateTime**](DateTime.md) | ISO 8601; missing: left as it is; null: cleared. | [optional] 
**publish** | **bool** | Publish the draft through content/publish: it waits for a future publish date. | [optional] [default to false]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


