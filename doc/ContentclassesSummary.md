# exponentialcms_client.model.ContentclassesSummary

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
**groups** | [**List<ContentclassesGroupRef>**](ContentclassesGroupRef.md) |  | [default to const []]
**container** | **bool** |  | 
**alwaysAvailable** | **bool** |  | 
**attributeCount** | **int** |  | 
**objectCount** | **int** | Published objects of the class. | 
**inApi** | **bool** | The content API (/api/content/v1/classes, GraphQL) serves the class. | 
**modified** | [**DateTime**](DateTime.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


