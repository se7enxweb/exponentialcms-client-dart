# exponentialcms_client.model.LinksDetail

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**url** | **String** |  | 
**valid** | **bool** | false: the link check (or an editor) found it broken. | 
**lastChecked** | **String** | ISO 8601; null: never checked. | 
**modified** | **String** | ISO 8601: the last change of the address or its state. | 
**usages** | [**List<LinksUsage>**](LinksUsage.md) | Published versions that link to it, of content the requester may read. | [default to const []]
**hiddenUsages** | **int** | Uses in content the requester may not read. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


