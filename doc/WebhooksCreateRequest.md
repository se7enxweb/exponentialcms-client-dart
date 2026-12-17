# exponentialcms_client.model.WebhooksCreateRequest

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**url** | **String** | http:// or https:// with a host, no user or password. | 
**events** | **Set<String>** | The events it wants (webhooks.eventKinds); none: every content event. | [optional] [default to const {}]
**siteAccesses** | **Set<String>** | Only events of these siteaccesses; none: all. | [optional] [default to const {}]
**classes** | **Set<String>** | Only events of these class identifiers; none: all but the excluded ones. | [optional] [default to const {}]
**subtrees** | **Set<int>** | Only events below these node ids. | [optional] [default to const {}]
**delivery** | **String** |  | [optional] 
**enabled** | **bool** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


