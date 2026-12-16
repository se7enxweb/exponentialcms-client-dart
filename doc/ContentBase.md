# exponentialcms_client.model.ContentBase

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** | The content object id. | 
**remoteId** | **String** |  | 
**classIdentifier** | **String** |  | 
**className** | **String** |  | 
**name** | **String** | The name, in the translation read. | 
**language** | **String** | The translation the fields are read in (eng-GB). | 
**languages** | **List<String>** |  | [default to const []]
**mainLanguage** | **String** |  | 
**published** | [**DateTime**](DateTime.md) |  | 
**modified** | [**DateTime**](DateTime.md) |  | 
**ownerId** | **int** |  | 
**sectionId** | **int** |  | 
**mainLocationId** | **int** |  | 
**url** | **String** | The address on the site, in this siteaccess. | 
**location** | [**Location**](Location.md) |  | 
**href** | **String** | This content in the API. | 
**fields** | [**Map<String, Object>**](Object.md) |  | [default to const {}]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


