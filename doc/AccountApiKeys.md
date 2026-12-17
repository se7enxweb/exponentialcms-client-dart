# exponentialcms_client.model.AccountApiKeys

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**canCreate** | **bool** |  | 
**maxKeys** | **int** | Active keys a user may have; 0: no limit. | 
**allowedScopes** | **List<String>** |  | [default to const []]
**expiryDays** | **List<int>** | The lifetimes offered (0: never expires). | [default to const []]
**items** | [**List<AccountApiKey>**](AccountApiKey.md) |  | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


