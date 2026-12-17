# exponentialcms_client.model.EditorialFormPage

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**locked** | **bool** | Another user holds the edit lock (content.ini [EditLockSettings]): the page shows the lock instead of the form, so a client leaves it to the PHP design. | 
**blocks** | [**List<EditorialFormPageBlocksInner>**](EditorialFormPageBlocksInner.md) |  | [default to const []]
**stylesheetFiles** | **List<String>** | The design stylesheets the blocks require, in order. | [default to const []]
**scriptFiles** | **List<String>** | The design scripts the blocks require, in order. | [default to const []]
**stylesheets** | **List<String>** | stylesheetFiles packed: the addresses to link. | [default to const []]
**scripts** | **List<String>** | scriptFiles packed: the addresses to load. | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


