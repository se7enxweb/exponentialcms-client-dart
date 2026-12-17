# exponentialcms_client.model.SearchSpelling

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **String** |  | 
**engine** | **String** | kernel (the built-in engine) or solr (ezfind). | 
**supported** | **bool** | The engine has a spell checker; false: suggestion is always null. | 
**suggestion** | **String** | The corrected text; null when the text is fine or nothing better is known. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


