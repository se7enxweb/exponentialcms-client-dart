# exponentialcms_client.model.ContentclassesClass

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**identifier** | **String** |  | 
**remoteId** | **String** |  | 
**name** | **String** |  | 
**names** | **Map<String, String>** | Language code => text; only the languages that have one. | [default to const {}]
**description** | **String** |  | 
**descriptions** | **Map<String, String>** | Language code => text; only the languages that have one. | [default to const {}]
**groups** | [**List<ContentclassesGroupRef>**](ContentclassesGroupRef.md) |  | [default to const []]
**container** | **bool** |  | 
**alwaysAvailable** | **bool** |  | 
**initialLanguage** | **String** |  | 
**objectNamePattern** | **String** | As stored, e.g. <short_title|title>. | 
**urlAliasPattern** | **String** | As stored; empty: the object name pattern. | 
**sortField** | **String** | The default sort of the children of a new node; null: a number this installation does not know. | 
**sortOrder** | **String** |  | 
**objectCount** | **int** |  | 
**inApi** | **bool** |  | 
**creatorId** | **int** |  | 
**modifierId** | **int** |  | 
**created** | [**DateTime**](DateTime.md) |  | 
**modified** | [**DateTime**](DateTime.md) |  | 
**draft** | [**ContentclassesDraft**](ContentclassesDraft.md) |  | 
**attributes** | [**List<ContentclassesAttribute>**](ContentclassesAttribute.md) |  | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


