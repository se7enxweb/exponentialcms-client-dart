# exponentialcms_client.model.EventsFeed

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**events** | [**List<EventsEvent>**](EventsEvent.md) |  | [default to const []]
**position** | **String** | Where the next request starts (after=). | 
**lost** | **bool** | The cursor was older than the journal files kept: events between were lost. | 
**more** | **bool** | More events wait after position: ask again at once. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


