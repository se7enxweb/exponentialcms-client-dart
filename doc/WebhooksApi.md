# exponentialcms_client.api.WebhooksApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**webhooksCreate**](WebhooksApi.md#webhookscreate) | **POST** /webhooks/endpoints | Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.
[**webhooksDelete**](WebhooksApi.md#webhooksdelete) | **DELETE** /webhooks/endpoints/{name} | Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.
[**webhooksDeliveries**](WebhooksApi.md#webhooksdeliveries) | **GET** /webhooks/deliveries | The delivery log, newest first, by end point and result.
[**webhooksEventKinds**](WebhooksApi.md#webhookseventkinds) | **GET** /webhooks/event-kinds | Every event kind an end point can ask for: content, explicit, test and package kinds.
[**webhooksGet**](WebhooksApi.md#webhooksget) | **GET** /webhooks/endpoints/{name} | One webhook end point.
[**webhooksList**](WebhooksApi.md#webhookslist) | **GET** /webhooks/endpoints | The webhook end points with their state, waiting and failed deliveries.
[**webhooksReplay**](WebhooksApi.md#webhooksreplay) | **POST** /webhooks/deliveries/replay | Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.
[**webhooksSecretRotate**](WebhooksApi.md#webhookssecretrotate) | **POST** /webhooks/endpoints/{name}/secret | Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.
[**webhooksTest**](WebhooksApi.md#webhookstest) | **POST** /webhooks/endpoints/{name}/test | Send a signed ping to an end point now and answer what the receiver said.
[**webhooksUpdate**](WebhooksApi.md#webhooksupdate) | **PATCH** /webhooks/endpoints/{name} | Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).


# **webhooksCreate**
> WebhooksSaved webhooksCreate(webhooksCreateRequest)

Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final webhooksCreateRequest = WebhooksCreateRequest(); // WebhooksCreateRequest | 

try {
    final result = api_instance.webhooksCreate(webhooksCreateRequest);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhooksCreateRequest** | [**WebhooksCreateRequest**](WebhooksCreateRequest.md)|  | 

### Return type

[**WebhooksSaved**](WebhooksSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksDelete**
> WebhooksDeleted webhooksDelete(name)

Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final name = name_example; // String | 

try {
    final result = api_instance.webhooksDelete(name);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String**|  | 

### Return type

[**WebhooksDeleted**](WebhooksDeleted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksDeliveries**
> WebhooksDeliveries webhooksDeliveries(endpoint, result, limit, ifNoneMatch)

The delivery log, newest first, by end point and result.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final endpoint = endpoint_example; // String | 
final result = result_example; // String | 
final limit = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.webhooksDeliveries(endpoint, result, limit, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksDeliveries: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **endpoint** | **String**|  | [optional] 
 **result** | **String**|  | [optional] 
 **limit** | **int**|  | [optional] [default to 50]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WebhooksDeliveries**](WebhooksDeliveries.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksEventKinds**
> WebhooksEventKinds webhooksEventKinds(ifNoneMatch)

Every event kind an end point can ask for: content, explicit, test and package kinds.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.webhooksEventKinds(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksEventKinds: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WebhooksEventKinds**](WebhooksEventKinds.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksGet**
> WebhooksEndpoint webhooksGet(name, ifNoneMatch)

One webhook end point.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final name = name_example; // String | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.webhooksGet(name, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WebhooksEndpoint**](WebhooksEndpoint.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksList**
> WebhooksEndpoints webhooksList(ifNoneMatch)

The webhook end points with their state, waiting and failed deliveries.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.webhooksList(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WebhooksEndpoints**](WebhooksEndpoints.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksReplay**
> WebhooksReplay webhooksReplay(webhooksReplayRequest)

Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final webhooksReplayRequest = WebhooksReplayRequest(); // WebhooksReplayRequest | 

try {
    final result = api_instance.webhooksReplay(webhooksReplayRequest);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksReplay: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **webhooksReplayRequest** | [**WebhooksReplayRequest**](WebhooksReplayRequest.md)|  | [optional] 

### Return type

[**WebhooksReplay**](WebhooksReplay.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksSecretRotate**
> WebhooksSecret webhooksSecretRotate(name, webhooksSecretRotateRequest)

Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final name = name_example; // String | 
final webhooksSecretRotateRequest = WebhooksSecretRotateRequest(); // WebhooksSecretRotateRequest | 

try {
    final result = api_instance.webhooksSecretRotate(name, webhooksSecretRotateRequest);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksSecretRotate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String**|  | 
 **webhooksSecretRotateRequest** | [**WebhooksSecretRotateRequest**](WebhooksSecretRotateRequest.md)|  | [optional] 

### Return type

[**WebhooksSecret**](WebhooksSecret.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksTest**
> WebhooksTestResult webhooksTest(name)

Send a signed ping to an end point now and answer what the receiver said.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final name = name_example; // String | 

try {
    final result = api_instance.webhooksTest(name);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksTest: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String**|  | 

### Return type

[**WebhooksTestResult**](WebhooksTestResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksUpdate**
> WebhooksSaved webhooksUpdate(name, webhooksUpdateRequest)

Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WebhooksApi();
final name = name_example; // String | 
final webhooksUpdateRequest = WebhooksUpdateRequest(); // WebhooksUpdateRequest | 

try {
    final result = api_instance.webhooksUpdate(name, webhooksUpdateRequest);
    print(result);
} catch (e) {
    print('Exception when calling WebhooksApi->webhooksUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String**|  | 
 **webhooksUpdateRequest** | [**WebhooksUpdateRequest**](WebhooksUpdateRequest.md)|  | [optional] 

### Return type

[**WebhooksSaved**](WebhooksSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

