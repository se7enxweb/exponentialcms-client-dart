# exponentialcms_client.model.AccessNode

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**nodeId** | **int** | The node asked for. | 
**read** | **bool** | Read it (content/read with its limitations). | 
**edit** | **bool** | Edit its content (content/edit). | 
**remove** | **bool** | Remove it (content/remove). | 
**hide_** | **bool** | Hide and reveal it (content/hide). | 
**move** | **bool** | Move it away (content/move; where to is checked per target). | 
**addLocation** | **bool** | Place its content at one more location. | 
**removeLocation** | **bool** | Remove this location of its content. | 
**create** | **bool** | Create something below it: true exactly when createClasses is not empty. | 
**createClasses** | **List<String>** | The identifiers of the classes the requester may create below it (content/create with its class and parent class limitations); empty when none. | [default to const []]
**editLanguages** | **List<String>** | The locales of the translations of its content the requester may edit (eng-GB ...). | [default to const []]
**createLanguages** | **List<String>** | The locales the requester may add a translation of its content in. | [default to const []]
**diff** | **bool** | Compare the versions of its content (content/diff). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


