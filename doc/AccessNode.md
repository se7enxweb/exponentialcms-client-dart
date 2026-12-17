# exponentialcms_client.model.AccessNode

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**nodeId** | **int** |  | 
**read** | **bool** |  | 
**edit** | **bool** |  | 
**remove** | **bool** |  | 
**hide_** | **bool** |  | 
**move** | **bool** | Move it away (where to is checked per target). | 
**addLocation** | **bool** |  | 
**removeLocation** | **bool** |  | 
**create** | **bool** | Create something below it. | 
**createClasses** | **List<String>** | The classes the requester may create below it (identifiers). | [default to const []]
**editLanguages** | **List<String>** | The languages of the content the requester may edit (locales). | [default to const []]
**createLanguages** | **List<String>** | The languages the requester may add a translation in. | [default to const []]
**diff** | **bool** | Compare its versions. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


