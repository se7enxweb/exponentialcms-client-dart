# exponentialcms_client.model.I18nLanguages

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**siteaccess** | **String** |  | 
**fallback** | [**List<I18nLanguage>**](I18nLanguage.md) | SiteLanguageList[]: the first is the main language of the siteaccess, then the order missing translations fall back through. | [default to const []]
**showUntranslated** | **bool** | Content in none of these languages is shown in its own main language. | 
**all** | [**List<I18nLanguage>**](I18nLanguage.md) | Every content language of the installation. | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


