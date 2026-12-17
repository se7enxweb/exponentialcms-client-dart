# exponentialcms_client.model.MigrationStatus

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pending** | **int** | Migrations that wait to be applied. | 
**failed** | **int** |  | 
**orphans** | **int** | Records whose migration file is gone. | 
**total** | **int** |  | 
**ready** | **bool** | The tables of the migrations exist. | 
**environment** | **String** |  | 
**engine** | **String** | The database engine: mysql, postgresql, sqlite, oracle, mongodb. | 
**lock** | **String** | Who holds the lock of the installation (empty: nobody). | 
**warnings** | **List<String>** |  | [default to const []]
**errors** | **List<String>** |  | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


