# exponentialcms_client.model.ExportPdfRequest

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**nodeId** | **int** |  | 
**tree** | **bool** | The children too (one level), as a tree export of Setup > PDF export. | [optional] [default to false]
**classes** | **List<String>** | The classes of the children a tree takes (default: every class). | [optional] [default to const []]
**title** | **String** | A front page with this title (default: none). | [optional] 
**dryRun** | **bool** |  | [optional] [default to false]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


