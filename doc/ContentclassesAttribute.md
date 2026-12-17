# exponentialcms_client.model.ContentclassesAttribute

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**identifier** | **String** |  | 
**datatype** | **String** |  | 
**name** | **String** |  | 
**names** | **Map<String, String>** | Language code => text; only the languages that have one. | [default to const {}]
**description** | **String** |  | 
**descriptions** | **Map<String, String>** | Language code => text; only the languages that have one. | [default to const {}]
**placement** | **int** | The order in the edit form. | 
**category** | **String** | The edit form tab (content.ini [ClassAttributeSettings]); null: the default. | 
**required_** | **bool** |  | 
**searchable** | **bool** |  | 
**translatable** | **bool** |  | 
**informationCollector** | **bool** |  | 
**inApi** | **bool** | The content API serves the field (not in HiddenFieldList[] or HiddenDatatypeList[], the class in the API). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


