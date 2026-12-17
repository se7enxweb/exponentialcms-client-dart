# exponentialcms_client.model.ViewOverride

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**block** | **String** | The block of override.ini (full_frontpage). | 
**source_** | **String** | The template it overrides (node/view/full.tpl). | 
**matchFile** | **String** | MatchFile of the block, below override/templates (full/frontpage.tpl). | 
**file** | **String** | The file found, from the installation root; null when no design has it. | 
**design** | **String** | The design the file was found in (media, standard). | 
**conditions** | **Map<String, String>** | The Match[] conditions of the block ({\"class_identifier\":\"frontpage\"}). | [default to const {}]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


