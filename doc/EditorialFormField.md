# exponentialcms_client.model.EditorialFormField

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **int** |  | 
**classAttributeId** | **int** |  | 
**identifier** | **String** |  | 
**name** | **String** | The class attribute's name in the site's locale. | 
**description** | **String** |  | 
**datatype** | **String** |  | 
**category** | **String** | The class attribute's category (empty: the default one). | 
**required_** | **bool** |  | 
**informationCollector** | **bool** |  | 
**canTranslate** | **bool** |  | 
**groupedInput** | **bool** | The datatype's edit template has several inputs (a fieldset with a legend). | 
**hidden** | **bool** | graphql.ini hides the field: no value is answered, and a client leaves the form to the PHP design. | 
**dataText** | **String** |  | 
**dataInt** | **int** |  | 
**dataFloat** | **num** |  | 
**account** | [**EditorialFormFieldAccount**](EditorialFormFieldAccount.md) |  | 
**settings** | [**EditorialFormFieldSettings**](EditorialFormFieldSettings.md) |  | 
**state** | [**Object**](.md) | What the datatype's edit template reads beyond the stored columns (expApiFormFieldState); null: the datatype answers none. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


