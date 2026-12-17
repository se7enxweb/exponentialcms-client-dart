# exponentialcms_client.model.MigrationRun

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**state** | **String** |  | 
**startedAt** | **String** |  | 
**finishedAt** | **String** |  | 
**runBy** | **String** | Who ran it: cli or web, and the system user. | 
**environment** | **String** |  | 
**captionBefore** | **String** | The caption taken before the run. | 
**captionAfter** | **String** |  | 
**commitId** | **String** |  | 
**tagName** | **String** |  | 
**pushState** | **String** |  | 
**message** | **String** |  | 
**migrations** | [**List<MigrationRunEntry>**](MigrationRunEntry.md) | The migrations the run wrote (only when one run is asked for: migrationRun). | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


