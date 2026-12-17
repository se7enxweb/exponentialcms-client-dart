# exponentialcms_client.model.I18nStatus

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**contentId** | **int** |  | 
**mainLanguage** | **String** |  | 
**alwaysAvailable** | **bool** | Shown in its main language where a translation is missing. | 
**translations** | [**List<I18nTranslation>**](I18nTranslation.md) |  | [default to const []]
**missing** | **List<String>** | Languages of the siteaccess without a translation. | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


