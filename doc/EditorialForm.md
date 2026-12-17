# exponentialcms_client.model.EditorialForm

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**objectId** | **int** |  | 
**version** | **int** |  | 
**language** | **String** |  | 
**languageName** | **String** | The language's international name, as the form's language line shows it. | 
**initialLanguage** | **String** |  | 
**objectName** | **String** |  | 
**classIdentifier** | **String** |  | 
**className** | **String** |  | 
**classDescription** | **String** |  | 
**categories** | [**EditorialFormCategories**](EditorialFormCategories.md) |  | 
**additionalTemplates** | **List<String>** | content.ini [EditSettings] AdditionalTemplates: the templates the form includes before its fields. | [default to const []]
**formToken** | **String** | The session's form token (ezxform_token), null without the form token extension. | 
**redirectAfter** | **String** | The session's LastAccessesURI: where the kernel goes after publish or discard. | 
**fields** | [**List<EditorialFormField>**](EditorialFormField.md) |  | [default to const []]
**page** | [**EditorialFormPage**](EditorialFormPage.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


