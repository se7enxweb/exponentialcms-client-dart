# exponentialcms_client.model.RichTextCustomTag

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** | The name as stored (an alias for an old tag id). | 
**tag** | **String** | The tag the name stands for; null for a tag the site does not define. | 
**library_** | **bool** |  | 
**inline** | **bool** |  | 
**attributes** | [**List<RichTextCustomTagAttribute>**](RichTextCustomTagAttribute.md) |  | [default to const []]
**errors** | **List<String>** |  | [default to const []]
**text** | **String** |  | 
**children** | [**List<RichTextCustomTag>**](RichTextCustomTag.md) |  | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


