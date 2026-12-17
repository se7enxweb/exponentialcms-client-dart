# exponentialcms_client.model.MailpreferencesPreferences

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**email** | **String** | The address, masked. | 
**account** | **bool** | The address belongs to a user account. | 
**master** | **bool** | Optional mail at all. | 
**suppressed** | **bool** | The address is on the suppression list: no optional mail. | 
**categories** | [**List<MailpreferencesCategory>**](MailpreferencesCategory.md) |  | [default to const []]
**changes** | [**Object**](.md) | After a change: category => on, off or pending_confirmation. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


