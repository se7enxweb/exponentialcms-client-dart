# exponentialcms_client.model.WebhooksEndpoint

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**url** | **String** | Scheme, host and path; the query and user part are not shown. | 
**events** | **List<String>** |  | [default to const []]
**siteAccesses** | **List<String>** |  | [default to const []]
**classes** | **List<String>** |  | [default to const []]
**subtrees** | **List<int>** |  | [default to const []]
**payload** | **String** |  | 
**delivery** | **String** |  | 
**enabled** | **bool** |  | 
**secretSet** | **bool** | The signing secret is stored (Setup > Secrets); never the secret. | 
**problem** | **String** | Why the end point gets nothing; null when it works. | 
**warnings** | **List<String>** |  | [default to const []]
**waiting** | **int** |  | 
**failed** | **int** |  | 
**lastResult** | **String** |  | 
**lastTime** | **String** |  | 
**source_** | **String** | ini: set in graphql.ini; table: kept in the database (exp_webhook_endpoint). | 
**readOnly** | **bool** | An end point of graphql.ini: webhooks.update and webhooks.delete refuse it (ini_endpoint); exp:graphql:webhooks --import moves it into the table. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


