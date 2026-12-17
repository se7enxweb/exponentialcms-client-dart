# exponentialcms_client.model.SitesSite

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**current** | **bool** | The siteaccess this request reached. | 
**public** | **bool** | Named in PublicSiteAccessList[]. | 
**locale** | **String** |  | 
**languages** | **List<String>** | SiteLanguageList[] in fallback order. | [default to const []]
**rootNodeId** | **int** |  | 
**design** | **String** |  | 
**url** | **String** | The address of its start page, as siteaccess_url() gives it. | 
**requireLogin** | **bool** | Only signed-in users see it (an administration, an intranet). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


