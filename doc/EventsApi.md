# exponentialcms_client.api.EventsApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**eventsFeed**](EventsApi.md#eventsfeed) | **GET** /events/feed | The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.
[**eventsKinds**](EventsApi.md#eventskinds) | **GET** /events/kinds | The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.


# **eventsFeed**
> EventsFeed eventsFeed(after, events, classes, subtreeId, limit, ifNoneMatch)

The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.

Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EventsApi();
final after = after_example; // String | The position of an earlier answer.
final events = []; // List<String> | The kinds; none: the content kinds. Explicit and package kinds only by name.
final classes = []; // List<String> | 
final subtreeId = 56; // int | Only content at or below this node.
final limit = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.eventsFeed(after, events, classes, subtreeId, limit, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EventsApi->eventsFeed: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **after** | **String**| The position of an earlier answer. | [optional] 
 **events** | [**List<String>**](String.md)| The kinds; none: the content kinds. Explicit and package kinds only by name. | [optional] [default to const []]
 **classes** | [**List<String>**](String.md)|  | [optional] [default to const []]
 **subtreeId** | **int**| Only content at or below this node. | [optional] 
 **limit** | **int**|  | [optional] [default to 50]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EventsFeed**](EventsFeed.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsKinds**
> EventsKinds eventsKinds(ifNoneMatch)

The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.

Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EventsApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.eventsKinds(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EventsApi->eventsKinds: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EventsKinds**](EventsKinds.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

